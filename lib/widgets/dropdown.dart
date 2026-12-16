  import 'package:material_ui/material_ui.dart';
  
  Widget dropdown<T>(
    String label,
    T? value,
    Map<T, String> options,
    ValueChanged<T?> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<T>(
        initialValue: value,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        items: [
          for (final o in options.entries)
            DropdownMenuItem(value: o.key, child: Text(o.value)),
        ],
        onChanged: onChanged,
        validator: (v) => v == null ? 'Required' : null,
      ),
    );
  }