import 'package:material_ui/material_ui.dart';
import '../color/appcolor.dart';
import '../models/customer_model.dart';

// Placeholder until Screen 4 is built
class CustomerDetailScreen extends StatelessWidget {
  final Customer customer;

  const CustomerDetailScreen({super.key, required this.customer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        foregroundColor: Colors.white,
        title: const Text('Customer Profile'),
      ),
      body: Center(child: Text(customer.name)),
    );
  }
}