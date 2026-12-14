import 'package:flutter/foundation.dart';
import 'package:rm_field_portal/models/customer_model.dart';
import 'package:rm_field_portal/services/database_service.dart';

class CustomerProvider extends ChangeNotifier{
  List<Map<String, dynamic>> _customerData = [];

  List<Map<String, dynamic>> get customerData => _customerData;

  void setCustomerData(List<Map<String, dynamic>> data) {
    _customerData = data;
    notifyListeners();
  }
  Map<String, dynamic>? getCustomerDetailById(String cif) {
    return _customerData.where((c) => c['cif'] == cif).firstOrNull;
  }

  Future<void> updateCustomerStatus(String cif, String status) async {
    await DatabaseService.instance.updateStatus(cif, parseStatus(status)!);
    // sqflite rows are read-only, so build a new list and a new map
    _customerData = [
      for (final c in _customerData)
        if (c['cif'] == cif) {...c, 'panStatus': status} else c,
    ];
    notifyListeners();
  }

  
}