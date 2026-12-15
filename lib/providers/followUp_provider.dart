import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:rm_field_portal/services/database_service.dart';

class FollowupProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _followUpData = [];

  List<Map<String, dynamic>> get followUpData => _followUpData;

  void setFollowUpData(List<Map<String, dynamic>> data) {
    _followUpData = data.map((r) => Map<String, dynamic>.from(r)).toList();
    notifyListeners();
  }

  Future<void> addFollowUp(
    String cif,
    String taskType,
    String dueDate,
    String dueTime,
    Map<String, dynamic> rm,
    Map<String, dynamic> cust,
  ) async {
    final newFollowUp = await DatabaseService.instance.addNewFollowUp(
      cif, taskType, dueDate, dueTime, rm, cust,
    );

    _followUpData.add(newFollowUp);
    notifyListeners(); // tells the Follow-ups screen and Home to rebuild
  }

  Map<String,dynamic> getFollowUpData(String id){
    List<Map <String,dynamic>> tt = _followUpData.toList();
    Map <String,dynamic> data = tt.where((dd) => dd['id'] == id).first;
    return data;
  }

Future<void> updateStatus(String id) async {
  final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

  await DatabaseService.instance.updateFollowUpStatus(id, today);

  _followUpData = [
    for (final c in _followUpData)
      if (c['id'] == id)
        {...c, 'active': 0, 'resolved': today}
      else
        c,
  ];
  notifyListeners();
}
}