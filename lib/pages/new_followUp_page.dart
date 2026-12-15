import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rm_field_portal/models/employee_model.dart';
import 'package:rm_field_portal/providers/customer_provider.dart';
import 'package:rm_field_portal/providers/followUp_provider.dart';
import 'package:rm_field_portal/providers/session_provider.dart';
import 'package:rm_field_portal/utils/app_toast.dart';
// import 'package:rm_field_portal/services/database_service.dart';

class NewFollowupPage extends StatefulWidget {
  const NewFollowupPage({super.key});

  @override
  State<NewFollowupPage> createState() => _NewFollowupPageState();
}

class _NewFollowupPageState extends State<NewFollowupPage> {
  final _formKey = GlobalKey<FormState>();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();

  static const _taskTypes = ['Call', 'Visit', 'KYC'];

  late final List<Map<String, dynamic>> _customers;
  late Employee _rm;
  Map<String, dynamic>? _customer;
  String? _taskType;
  DateTime? _date;
  TimeOfDay? _time;

  @override
  void initState() {
    super.initState();
    // Assumes this list holds only the logged-in RM's customers
    _customers = context.read<CustomerProvider>().customerData;
    _rm = context.read<SessionProvider>().employee!;
  }

  @override
  void dispose() {
    _dateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? today,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
    );
    if (picked == null || !mounted) return;
    _date = picked;
    _dateController.text =
        MaterialLocalizations.of(context).formatMediumDate(picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time ?? TimeOfDay.now(),
    );
    if (picked == null || !mounted) return;
    _time = picked;
    _timeController.text = picked.format(context);
  }

  void _onSave() async {
    if (!_formKey.currentState!.validate()) return;

    final due = DateTime(
      _date!.year, _date!.month, _date!.day, _time!.hour, _time!.minute,
    );
    if (due.isBefore(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Choose a future time')),
      );
      return;
    }
    final dueDateStr = DateFormat('yyyy-MM-dd').format(due);   // 2026-12-05
    final dueTimeStr = DateFormat('hh:mm a').format(due); 
    try{
      await context.read<FollowupProvider>().addFollowUp(
        _customer!['cif'], 
        _taskType!, 
        dueDateStr.toString(), 
        dueTimeStr.toString(), 
        _rm.toMap(), 
        _customer!
        );
        if (!mounted) return;
        AppToast.success(context, 
        "FollowUp added Successfully");
        Navigator.of(context).pop(true);
        }catch(e){
        if (!mounted) return;
        debugPrint(e.toString());
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not save follow-up. Try again.')),
        );
        }
  }

  InputDecoration _decoration(String label, [IconData? icon]) {
    return InputDecoration(
      labelText: label,
      suffixIcon: icon == null ? null : Icon(icon),
      border: const OutlineInputBorder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Follow-up')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<Map<String, dynamic>>(
                isExpanded: true,
                decoration: _decoration('Customer'),
                items: [
                  for (final c in _customers)
                    DropdownMenuItem(
                      value: c,
                      child: Text(
                        '${c['name']} (${c['cif']})',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: (value) => _customer = value,
                validator: (v) => v == null ? 'Select a customer' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                decoration: _decoration('Task type'),
                items: [
                  for (final type in _taskTypes)
                    DropdownMenuItem(value: type, child: Text(type)),
                ],
                onChanged: (value) => _taskType = value,
                validator: (v) => v == null ? 'Select a task type' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _dateController,
                readOnly: true,
                onTap: _pickDate,
                decoration: _decoration('Due date', Icons.calendar_today),
                validator: (v) => _date == null ? 'Select a date' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _timeController,
                readOnly: true,
                onTap: _pickTime,
                decoration: _decoration('Due time', Icons.access_time),
                validator: (v) => _time == null ? 'Select a time' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _onSave,
                child: const Text('Save follow-up'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}