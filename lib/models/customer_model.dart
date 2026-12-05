enum CustomerStatus { hot, verified, pendingKyc, closed }

class Customer {
  final String cif;
  final String name;
  final String segment;
  final CustomerStatus status;
  final String location;
  final String mobile;
  final String email;
  final String panStatus;
  final String currentProduct;
  final String eligibleLimit;
  final String rmId;
  final String rmName;
  final String rmAssignedOn;

  const Customer({
    required this.cif,
    required this.name,
    required this.segment,
    required this.status,
    required this.location,
    required this.mobile,
    required this.email,
    required this.panStatus,
    required this.currentProduct,
    required this.eligibleLimit,
    required this.rmId,
    required this.rmName,
    required this.rmAssignedOn
  });

  // "Amit Verma" -> "AV"
  String get initials {
    final p = name.trim().split(' ');
    return (p.first[0] + (p.length > 1 ? p.last[0] : '')).toUpperCase();
  }
}