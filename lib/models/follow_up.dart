class FollowUp {
  final String id;
  final String employeeId;
  final String customerCif;
  final String name;
  final String created;     // yyyy-MM-dd
  final String? resolved;   // yyyy-MM-dd, null until resolved
  final String taskType;
  final String dueDate;     // yyyy-MM-dd
  final String dueTime;     // hh:mm a
  final bool active;

  const FollowUp({
    required this.id,
    required this.employeeId,
    required this.customerCif,
    required this.name,
    required this.created,
    this.resolved,
    required this.taskType,
    required this.dueDate,
    required this.dueTime,
    this.active = true,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'employeeId': employeeId,
        'customerCif': customerCif,
        'name': name,
        'created': created,
        'resolved': resolved,
        'taskType': taskType,
        'dueDate': dueDate,
        'dueTime': dueTime,
        'active': active ? 1 : 0, // SQLite has no bool
      };
}