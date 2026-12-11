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
  Map<String, dynamic> toMap() {
  return {
    'cif': cif,
    'name': name,
    'segment': segment,
    'status': status.name,
    'location': location,
    'mobile': mobile,
    'email': email,
    'panStatus': panStatus,
    'currentProduct': currentProduct,
    'eligibleLimit': eligibleLimit,
    'rmId': rmId,
    'rmName': rmName,
    'rmAssignedOn': rmAssignedOn,
  };
}

  // "Amit Verma" -> "AV"
  String get initials {
    final p = name.trim().split(' ');
    return (p.first[0] + (p.length > 1 ? p.last[0] : '')).toUpperCase();
  }
}
  CustomerStatus? parseStatus(String? value) {
  final text = value
      .toString()
      .split('.')
      .last
      .toLowerCase()
      .replaceAll(RegExp('[^a-z]'), '');

  for (final status in CustomerStatus.values) {
    if (status.name.toLowerCase() == text) return status;
  }
  return null;
}

String initialsOf(Object? name) {
  final parts = (name?.toString() ?? '').trim().split(RegExp(r'\s+'));
  if (parts.first.isEmpty) return '?';
  return (parts.first[0] + (parts.length > 1 ? parts.last[0] : ''))
      .toUpperCase();
}