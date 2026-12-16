import 'package:material_ui/material_ui.dart';
import 'package:rm_field_portal/models/employee_model.dart';
import 'package:provider/provider.dart';
import 'package:rm_field_portal/providers/customer_provider.dart';
import 'package:rm_field_portal/providers/session_provider.dart';
// import 'package:rm_field_portal/utils/app_route.dart';
import 'package:rm_field_portal/utils/app_toast.dart';
import '../widgets/dropdown.dart';
import '../widgets/input_field.dart';

enum CustomerStatus { hot, verified, pendingKyc, closed }

class NewCustomer extends StatefulWidget{
  const NewCustomer({super.key});

  @override
  State <StatefulWidget> createState() => _NewCustomerState();
}

class _NewCustomerState extends State<NewCustomer>{
  Employee? e;
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _location = TextEditingController();
  final _mobile = TextEditingController();
  final _email = TextEditingController();

  String? _panStatus;
  CustomerStatus? _status;
  String? _segment ;
  @override
  void initState() {
    super.initState();
    e = context.read<SessionProvider>().employee!;
  }
  @override
  void dispose() {
    for (final c in [_name, _location, _mobile, _email]) {
      c.dispose();
    }
    super.dispose();
  }
    void _save() async {
    if (!_formKey.currentState!.validate()) return;

    final employee = e;
    if (employee == null) {
      AppToast.error(context,'Log in again to save this customer');
      return;
    }

    // final customer = {
      final String name = _name.text.trim();
      final String segment = _segment!;
      final String status =  _status!.name;
      final String location = _location.text.trim();
      final String mobile =  _mobile.text.trim();
      final String email =  _email.text.trim();
      final String panStatus = _panStatus!;
      // Change empId and name to match your Employee model
      final String rmId = employee.id;
      final String rmName = employee.name;
    // };
    // debugPrint('$customer');
    try{
      await context.read<CustomerProvider>().addCustomer(name, segment, status, location, mobile, email, panStatus, rmId, rmName);
      if(!mounted) return;
      AppToast.success(context, 'Customer added Successfully');
      Navigator.of(context).pop(true);
    }catch(e,st){
      debugPrint('Save failed: $e\n$st');
      if(!mounted) return;
      AppToast.error(context, 'Error while adding the customer');
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New customer')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                field('Name', _name),
                dropdown<String>(
                  'Segment',
                  _segment,
                  const {
                    'Retail Banking': 'Retail Banking',
                    'SME Banking': 'SME Banking',
                    'Wealth Management': 'Wealth Management',
                  },
                  (v) => _segment = v,
                ),
                dropdown<CustomerStatus>(
                  'Status',
                  _status,
                  const {
                    CustomerStatus.hot: 'Hot',
                    CustomerStatus.verified: 'Verified',
                    CustomerStatus.pendingKyc: 'Pending KYC',
                    CustomerStatus.closed: 'Closed',
                  },
                  (v) => _status = v,
                ),
                field('Location', _location),
                field(
                  'Mobile',
                  _mobile,
                  keyboard: TextInputType.phone,
                  validator: (v) {
                    final digits = (v ?? '').replaceAll(RegExp(r'\D'), '');
                    return digits.length < 10 ? 'Enter a valid mobile number' : null;
                  },
                ),
                field(
                  'Email',
                  _email,
                  keyboard: TextInputType.emailAddress,
                  validator: (v) =>
                      (v ?? '').contains('@') ? null : 'Enter a valid email',
                ),
                dropdown<String>(
                  'PAN status',
                  _panStatus,
                  const {'Verified': 'Verified', 'Pending': 'Pending'},
                  (v) => _panStatus = v,
                ),
                FilledButton(
                  onPressed: _save,
                  child: const Text('Save customer'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}