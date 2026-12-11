import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rm_field_portal/models/employee_model.dart';
import 'package:rm_field_portal/pages/dashboard.dart';
import 'package:rm_field_portal/providers/customer_provider.dart';
import 'package:rm_field_portal/services/database_service.dart';
import 'package:rm_field_portal/utils/app_route.dart';
import '../providers/session_provider.dart';
import '../providers/followUp_provider.dart';
import '../utils/app_toast.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _employeeIdController = TextEditingController();
  final _employeePasswordController = TextEditingController();

  // The FutureBuilder listens to this. It is null until Sign In is tapped.
  Future<void>? _loginFuture;

  @override
  void dispose() {
    _employeeIdController.dispose();
    _employeePasswordController.dispose();
    super.dispose();
  }

  void _onSignInPressed() {
    final id = _employeeIdController.text.trim();
    final pass = _employeePasswordController.text;

    // Validate first, so the loader doesn't flash for empty fields.
    if (id.isEmpty || pass.isEmpty) {
      AppToast.warning(
        context,
        'Missing details',
        'Enter ${id.isEmpty ? 'Employee ID' : 'Password'}',
      );
      return;
    }

    // Use a block body so setState doesn't receive a Future.
    setState(() {
      _loginFuture = _login(id, pass);
    });
  }

  Future<void> _login(String id, String pass) async {
    try {
      final employeeMap = await DatabaseService.instance.getEmployeeById(id);
      final followUpData = await DatabaseService.instance.getFollowUpData(id);
      final customerData = await DatabaseService.instance.getCustomerData(id);

      if (!mounted) return;

      // Convert Map into Employee object.
      final emp =
          employeeMap == null ? null : Employee.fromMap(employeeMap);

      if (emp == null || emp.password != pass) {
        AppToast.error(
          context,
          'Login failed',
          'Incorrect Employee ID or password',
        );
        return;
      }

      context.read<SessionProvider>().login(emp);
      context.read<FollowupProvider>().setFollowUpData(followUpData);
      context.read<CustomerProvider>().setCustomerData(customerData);

      AppToast.success(
        context,
        'Welcome back, ${emp.name}',
        'Signed in successfully',
      );

      Navigator.of(context).pushReplacement(
        AppRoute.fade(const Dashboard()),
      );
    } catch (e, stack) {
      debugPrint('Login error: $e\n$stack');

      if (!mounted) return;
      AppToast.error(
        context,
        'Login failed',
        'Something went wrong. Please try again.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder<void>(
          future: _loginFuture,
          builder: (context, snapshot) {
            // Show the loader while customer data is being fetched.
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            return _buildLoginForm(context);
          },
        ),
      ),
    );
  }

  Widget _buildLoginForm(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 32),

          // Logo
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: theme.colorScheme.secondary,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const ImageIcon(
              AssetImage('assets/icons/rm-file.png'),
            ),
          ),
          const SizedBox(height: 16),

          // Title + subtitle
          Text('RM Field Portal', style: theme.textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(
            'Sign in to manage daily customer visits',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),

          // Employee ID
          TextField(
            controller: _employeeIdController,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.badge_outlined),
              labelText: 'Employee ID',
              hintText: 'e.g., EMP10429',
            ),
          ),
          const SizedBox(height: 16),

          // Password
          TextField(
            controller: _employeePasswordController,
            obscureText: true,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.lock_outline),
              suffixIcon: Icon(Icons.visibility_outlined),
              labelText: 'Password',
            ),
          ),
          const SizedBox(height: 12),

          // Checkbox + Forgot password
          Row(
            children: [
              Checkbox(value: false, onChanged: (_) {}),
              const Flexible(child: Text('Keep me signed in')),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child: const Text('Forgot Password?'),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Sign In button
          ElevatedButton(
            onPressed: _onSignInPressed,
            child: const Text('Sign In'),
          ),

          // Footer
          Text(
            'Internal Use Only • v1.0.0',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}