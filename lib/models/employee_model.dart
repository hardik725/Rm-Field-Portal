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
}