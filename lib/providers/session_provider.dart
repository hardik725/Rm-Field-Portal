import 'package:flutter/foundation.dart';
import '../models/employee_model.dart';

class SessionProvider extends ChangeNotifier {
  Employee? _employee;

  Employee? get employee => _employee;
  bool get isLoggedIn => _employee != null;

  void login(Employee e) {
    _employee = e;
    notifyListeners();
  }

  void logout() {
    _employee = null;
    notifyListeners();
  }
}