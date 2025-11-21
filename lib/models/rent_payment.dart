class RentPayment {
  final String id;
  final String tenantId;
  final String tenantName;
  final String room;
  final double amount;
  final DateTime dueDate;
  final DateTime? paidDate;
  final String status; // Paid, Late, Due
  final String? paymentMethod;

  RentPayment({
    required this.id,
    required this.tenantId,
    required this.tenantName,
    required this.room,
    required this.amount,
    required this.dueDate,
    this.paidDate,
    required this.status,
    this.paymentMethod,
  });

  // Helper to check if payment is overdue
  bool get isOverdue {
    return status == 'Due' && dueDate.isBefore(DateTime.now());
  }

  // Helper to get days late
  int get daysLate {
    if (status != 'Due' || !isOverdue) return 0;
    return DateTime.now().difference(dueDate).inDays;
  }
}