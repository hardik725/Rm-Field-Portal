import 'package:material_ui/material_ui.dart';


class CustomerListScreen extends StatelessWidget {
  const CustomerListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        foregroundColor: Colors.white,
        title: const Text('Customer Directory'),
      ),
      body: const Center(child: Text('Customer list goes here')),
    );
  }
}