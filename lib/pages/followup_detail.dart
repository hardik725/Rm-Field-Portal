import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rm_field_portal/providers/followUp_provider.dart';
import 'package:rm_field_portal/utils/app_toast.dart';
import '../color/appcolor.dart';
import '../widgets/status_chip.dart';
import '../widgets/field.dart';

class FollowupDetail extends StatefulWidget {
  final String id;
  const FollowupDetail({super.key, required this.id});

  @override
  State<FollowupDetail> createState() => _FollowupDetailState();
}

class _FollowupDetailState extends State<FollowupDetail> {
  // '2026-12-05' -> '05 Dec 2026'; empty/invalid -> ''
  String _fmtDate(dynamic v) {
    if (v == null || v.toString().isEmpty) return '';
    final d = DateTime.tryParse(v.toString());
    return d == null ? v.toString() : DateFormat('dd MMM yyyy').format(d);
  }

  IconData _taskIcon(String? type) {
    switch (type) {
      case 'Call':
        return Icons.call;
      case 'Visit':
        return Icons.location_on;
      case 'KYC':
        return Icons.badge;
      default:
        return Icons.task_alt;
    }
  }
bool _isSaving = false;

Future<void> _onResolve() async {
  if (_isSaving) return;
  setState(() => _isSaving = true);

  try {
    await context.read<FollowupProvider>().updateStatus(widget.id);
    if (!mounted) return;
    AppToast.success(context, 'Status updated successfully.');
  } catch (e) {
    debugPrint(e.toString());
    if (!mounted) return;
    AppToast.error(context, 'Failed to update the status.');
  } finally {
    if (mounted) setState(() => _isSaving = false);
  }
}
  @override
  Widget build(BuildContext context) {
    final data = context.watch<FollowupProvider>().getFollowUpData(widget.id);

    final isActive = data['active'] == 1;
    final resolved = data['resolved'];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        foregroundColor: Colors.white,
        title: const Text('Follow-up Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ---- Header card ----
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black12),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: AppColors.navy,
                    child: Icon(_taskIcon(data['taskType']),
                        color: Colors.white),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          (data['name'] ?? '-').toString(),
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 4),
                        Text('CIF: ${data['customerCif']}',
                            style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                  ),
                  StatusChip(active: isActive),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ---- Task section ----
            const _SectionTitle('Task'),
            Field(label: 'Task type', value: data['taskType']?.toString()),
            Field(label: 'Follow-up ID', value: data['id']?.toString()),
            Field(label: 'Assigned RM', value: data['employeeId']?.toString()),

            // ---- Schedule section ----
            const SizedBox(height: 8),
            const _SectionTitle('Schedule'),
            Row(
              children: [
                Expanded(
                  child: Field(
                      label: 'Due date', value: _fmtDate(data['dueDate'])),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Field(
                      label: 'Due time', value: data['dueTime']?.toString()),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Field(
                      label: 'Created', value: _fmtDate(data['created'])),
                ),
                const SizedBox(width: 12),
                Expanded(
                  // stays an empty box while resolved is null
                  child: Field(
                      label: 'Resolved', value: _fmtDate(resolved)),
                ),
              ],
            ),
            if (isActive) ...[
              const SizedBox(height: 24),
              SizedBox(
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: _isSaving ? null : _onResolve,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.navy,
                    foregroundColor: Colors.white,
                  ),
                  icon: _isSaving
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.check_circle_outline),
                  label: const Text('Mark as resolved'),
                ),
              ),
            ],            
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text.toUpperCase(),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              letterSpacing: 1,
              fontWeight: FontWeight.w700,
              color: Colors.black54,
            ),
      ),
    );
  }
}

