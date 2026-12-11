import 'package:flutter/foundation.dart';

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

  
}