class FollowUp {
  final String id;
  final String employeeId;
  final String customerCif;
  final String name;
  final String taskType;
  final String dueDate;
  final String dueTime;

  const FollowUp({
      required this.id,
      required this.employeeId,
      required this.customerCif,
      required this.name,
      required this.taskType,
      required this.dueDate,
      required this.dueTime,
      });
  Map<String, dynamic> toMap() {
  return {
    'id': id,
    'employeeId': employeeId,
    'customerCif': customerCif,
    'name': name,
    'taskType': taskType,
    'dueDate': dueDate,
    'dueTime': dueTime,
  };
}
}