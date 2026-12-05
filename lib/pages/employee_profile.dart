import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rm_field_portal/utils/app_route.dart';
import '../color/appcolor.dart';
import '../providers/session_provider.dart';
import '../pages/login_page.dart'; // adjust path if needed
import '../utils/app_toast.dart';

class EmployeeProfile extends StatelessWidget {
  const EmployeeProfile({super.key});

  String _initials(String name) {
    final p = name.trim().split(RegExp(r'\s+'));
    return p.length == 1
        ? p.first[0].toUpperCase()
        : (p.first[0] + p.last[0]).toUpperCase();
  }

  Widget _row(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(color: AppColors.textSecondary)),
          const Spacer(),
          Flexible(
            child: Text(value,
                textAlign: TextAlign.end,
                style: const TextStyle(fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }

  void _logout(BuildContext context) {
    context.read<SessionProvider>().logout();
    AppToast.success(context, 'User LoggedOut successfully');
    Navigator.of(context).pushAndRemoveUntil(
      AppRoute.fade(const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final e = context.watch<SessionProvider>().employee;
    if (e == null) {
      return const Scaffold(body: Center(child: Text('Not signed in')));
    }
    final theme = Theme.of(context);
    final target = double.tryParse(e.monthlyTarget) ?? 0;
    final achieved = double.tryParse(e.achievedAmount) ?? 0;
    final ratio = target == 0 ? 0.0 : (achieved / target).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header with avatar
          Container(
            width: double.infinity,
            color: AppColors.navy,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 38,
                      backgroundColor: AppColors.primary,
                      child: Text(
                        _initials(e.name),
                        style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(e.name,
                        style: theme.textTheme.titleMedium
                            ?.copyWith(color: Colors.white)),
                    const SizedBox(height: 2),
                    Text(e.designation,
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: AppColors.headerSubtext)),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Info card
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Column(
                    children: [
                      _row(Icons.badge_outlined, 'Employee ID', e.id),
                      _row(Icons.mail_outline, 'Email', e.email),
                      _row(Icons.phone_outlined, 'Phone', e.phone),
                      _row(Icons.location_city_outlined, 'Branch', e.branchName),
                      _row(Icons.supervisor_account_outlined, 'Manager',
                          e.reportingManagerName),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Target progress
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Monthly Target',
                              style: theme.textTheme.titleSmall),
                          Text('${(ratio * 100).round()}%',
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primary)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: ratio,
                          minHeight: 8,
                          backgroundColor: AppColors.divider,
                          color: AppColors.success,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Sign out
                OutlinedButton.icon(
                  onPressed: () => _logout(context),
                  icon: const Icon(Icons.logout, color: AppColors.error),
                  label: const Text('Sign Out',
                      style: TextStyle(color: AppColors.error)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.error),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}