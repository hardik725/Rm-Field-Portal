import 'package:flutter/foundation.dart';

class FollowupProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _followUpData = [];

  List<Map<String, dynamic>> get followUpData => _followUpData;

  void setFollowUpData(List<Map<String, dynamic>> data) {
    _followUpData = data;
    notifyListeners();
  }
}