import 'package:material_ui/material_ui.dart';
import '../color/appcolor.dart';
import '../models/customer_model.dart';

class StatusBadge extends StatelessWidget {
  final CustomerStatus status;

  const StatusBadge({super.key, required this.status});

  String get _label {
    switch (status) {
      case CustomerStatus.hot:
        return 'HOT';
      case CustomerStatus.verified:
        return 'VERIFIED';
      case CustomerStatus.pendingKyc:
        return 'PENDING';
      case CustomerStatus.closed:
        return 'CLOSED';
    }
  }

  Color get _color {
    switch (status) {
      case CustomerStatus.hot:
        return AppColors.primaryDark;
      case CustomerStatus.verified:
        return AppColors.success;
      case CustomerStatus.pendingKyc:
        return AppColors.pending;
      case CustomerStatus.closed:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        _label,
        style: Theme.of(context)
            .textTheme
            .bodySmall
            ?.copyWith(color: _color, fontWeight: FontWeight.bold),
      ),
    );
  }
}