import 'package:material_ui/material_ui.dart';

class StatusChip extends StatelessWidget {
  final bool active;
  const StatusChip({
    super.key,
    required this.active
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? Colors.green : Colors.grey;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        active ? 'Active' : 'Inactive',
        style: TextStyle(
            color: color.shade700, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}