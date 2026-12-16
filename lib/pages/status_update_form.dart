import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
// import 'package:rm_field_portal/models/customer_model.dart';
// import 'package:rm_field_portal/models/customer_model.dart';
// import 'package:rm_field_portal/services/database_service.dart';
import '../providers/customer_provider.dart';

enum CustomerStatus {
  hot('Hot'),
  verified('Verified'),
  pendingKyc('Pending KYC'),
  closed('Closed');

  const CustomerStatus(this.label);
  final String label;
}

class StatusUpdateForm extends StatefulWidget {
  
  const StatusUpdateForm({super.key,
  required this.cif,
  required this.currentStatus});
  final String cif;
  final String currentStatus;
  @override
  State<StatusUpdateForm> createState() => _StatusUpdateFormState();
}

class _StatusUpdateFormState extends State<StatusUpdateForm> {
  final _formKey = GlobalKey<FormState>();
  final _remarks = TextEditingController();
  CustomerStatus? _status;
  CustomerStatus? _parseStatus(String raw) {
  final value = raw.trim().toLowerCase();
  for (final status in CustomerStatus.values) {
    if (status.name.toLowerCase() == value ||
        status.label.toLowerCase() == value) {
      return status;
    }
  }
  return null; // unknown value: nothing preselected
  }
  @override
  void initState() {
    super.initState();
    _status = _parseStatus(widget.currentStatus);
  }

  @override
  void dispose() {
    _remarks.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    // final status = _status!;

    try {
      await context
          .read<CustomerProvider>()
          .updateCustomerStatus(widget.cif, _status!.name);
      if (!mounted) return;
      Navigator.of(context).pop(true);// true = something changed
    } catch (e) {
      debugPrint('Status update failed: $e');

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not update status')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update PanStatus')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<CustomerStatus>(
                initialValue: _status,
                decoration: const InputDecoration(
                  labelText: 'Customer status',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final status in CustomerStatus.values)
                    DropdownMenuItem(value: status, child: Text(status.label)),
                ],
                onChanged: (value) => setState(() => _status = value),
                validator: (value) => value == null ? 'Select a status' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _remarks,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Remarks (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _onSubmit,
                child: const Text('Update status'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}