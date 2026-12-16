import 'package:material_ui/material_ui.dart';
  String? _required(String? value) =>
      value == null || value.trim().isEmpty ? 'Required' : null;
      
  Widget field(
    String label,
    TextEditingController controller, {
    TextInputType? keyboard,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: validator ?? _required,
      ),
    );
  }