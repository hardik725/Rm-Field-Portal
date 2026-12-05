import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rm_field_portal/pages/dashboard.dart';
import 'package:rm_field_portal/utils/app_route.dart';
import '../data/employee_data.dart';
import '../providers/session_provider.dart';
import '../utils/app_toast.dart';
import '../utils/app_toast.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _employeeIdController = TextEditingController();
  final _employeePasswordController = TextEditingController();
  void _login(){
    final id = _employeeIdController.text.trim();
    final pass = _employeePasswordController.text.trim();
    if (id.isEmpty || pass.isEmpty) {
      AppToast.warning(context, 'Missing details', 'Enter ${id.isEmpty ? 'Employee Id' : 'password'}');
      return;
    }
    final match = dummyEmployee.where((e) => e.id == id).toList();
    if (match.isEmpty) {
      AppToast.error(context, 'User not found', 'Check your Employee ID');
      return;
    }
    if (match.first.password != pass) {
      AppToast.error(context, 'Wrong password', 'Please try again');
      return;
    }
    context.read<SessionProvider>().login(match.first);
    AppToast.success(context, 'Welcome back, ${match.first.name}', 'Signed in successfully');
    Navigator.of(context).pushReplacement(
      AppRoute.fade(const Dashboard())
    );
  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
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
                child: Icon(
                  Icons.account_balance,
                  color: theme.colorScheme.onSecondary,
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
                decoration: InputDecoration(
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
                decoration: InputDecoration(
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
                onPressed: _login,
                child: const Text('Sign In'),
              ),
              const SizedBox(height: 32),

              // Footer
              Text(
                'Internal Use Only • v1.0.0',
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}