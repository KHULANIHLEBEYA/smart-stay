class Tenant {
  final String id;
  final String name;
  final String room;
  final DateTime leaseEnd;
  final String status; // Active, Late, Vacant
  final String phone;
  final String email;
  final double rentAmount;
  final String? photoUrl;
  final DateTime moveInDate;
  final String property;

  Tenant({
    required this.id,
    required this.name,
    required this.room,
    required this.leaseEnd,
    required this.status,
    required this.phone,
    required this.email,
    required this.rentAmount,
    this.photoUrl,
    required this.moveInDate,
    required this.property,
  });

  // Helper methods that return simple data (not Flutter types)
  String get statusColorValue {
    switch (status.toLowerCase()) {
      case 'active':
        return '0xFF4CAF50';
      case 'late':
        return '0xFFFF9800';
      case 'vacant':
        return '0xFFF44336';
      default:
        return '0xFF666666';
    }
  }

  String get statusIconName {
    switch (status.toLowerCase()) {
      case 'active':
        return 'check_circle';
      case 'late':
        return 'warning';
      case 'vacant':
        return 'cancel';
      default:
        return 'help';
    }
  }
}