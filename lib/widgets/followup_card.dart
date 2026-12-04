import 'package:material_ui/material_ui.dart';

class FollowUpCard extends StatelessWidget {
  final String customerName;
  final String taskType;
  final String dueTime;

  const FollowUpCard({
    super.key,
    required this.customerName,
    required this.taskType,
    required this.dueTime,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: Color(0xFFFFFFFF),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(customerName, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.access_time,
                          size: 14, color: Color(0xFF5E6C84)),
                      const SizedBox(width: 4),
                      Text(dueTime, style: theme.textTheme.bodySmall),
                    ],
                  ),
                ],
              ),
            ),
            // Task type pill
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF053C6D).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                taskType,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: Color(0xFF053C6D)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}