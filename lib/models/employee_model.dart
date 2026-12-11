class Employee {
  final String id;
  final String password;
  final String name;
  final String email;
  final String phone;
  final String designation;
  final String role;
  final String department;
  final String branchId;
  final String branchName;
  final String region;
  final String reportingManagerId;
  final String reportingManagerName;
  final String joiningDate;
  final String monthlyTarget;
  final String achievedAmount;
  final int totalClients;
  final int activeLeads;
  final String status;

  const Employee({
    required this.id,
    required this.password,
    required this.name,
    required this.email,
    required this.phone,
    required this.designation,
    required this.role,
    required this.department,
    required this.branchId,
    required this.branchName,
    required this.region,
    required this.reportingManagerId,
    required this.reportingManagerName,
    required this.joiningDate,
    required this.monthlyTarget,
    required this.achievedAmount,
    required this.totalClients,
    required this.activeLeads,
    required this.status,
  });
  factory Employee.fromMap(Map<String, dynamic> map) {
  return Employee(
    id: map['id'],
    name: map['name'],
    email: map['email'],
    phone: map['phone'],
    designation: map['designation'],
    role: map['role'],
    department: map['department'],
    branchId: map['branchId'],
    branchName: map['branchName'],
    region: map['region'],
    reportingManagerId: map['reportingManagerId'],
    reportingManagerName: map['reportingManagerName'],
    joiningDate: map['joiningDate'],
    monthlyTarget: map['monthlyTarget'],
    achievedAmount: map['achievedAmount'],
    totalClients: map['totalClients'],
    activeLeads: map['activeLeads'],
    status: map['status'],
    password: map['password'],
  );
}
  Map<String, dynamic> toMap() {
  return {
    'id': id,
    'password': password,
    'name': name,
    'email': email,
    'phone': phone,
    'designation': designation,
    'role': role,
    'department': department,
    'branchId': branchId,
    'branchName': branchName,
    'region': region,
    'reportingManagerId': reportingManagerId,
    'reportingManagerName': reportingManagerName,
    'joiningDate': joiningDate,
    'monthlyTarget': monthlyTarget,
    'achievedAmount': achievedAmount,
    'totalClients': totalClients,
    'activeLeads': activeLeads,
    'status': status,
  };
}
}

