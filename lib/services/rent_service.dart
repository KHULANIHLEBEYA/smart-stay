import '../models/rent_payment.dart';

class RentService {
  static List<RentPayment> getSampleRentData() {
    final now = DateTime.now();
    final currentMonth = DateTime(now.year, now.month, 1);
    
    return [
      RentPayment(
        id: '1',
        tenantId: '1',
        tenantName: 'John Mokoena',
        room: 'A12',
        amount: 3500.00,
        dueDate: DateTime(now.year, now.month, 1),
        paidDate: DateTime(now.year, now.month, 1),
        status: 'Paid',
        paymentMethod: 'Bank Transfer',
      ),
      RentPayment(
        id: '2',
        tenantId: '2',
        tenantName: 'Lerato Dlamini',
        room: 'B05',
        amount: 3200.00,
        dueDate: DateTime(now.year, now.month, 1),
        paidDate: null,
        status: 'Late',
        paymentMethod: null,
      ),
      RentPayment(
        id: '3',
        tenantId: '3',
        tenantName: 'Thabo Nkosi',
        room: 'C07',
        amount: 3800.00,
        dueDate: DateTime(now.year, now.month, 1),
        paidDate: DateTime(now.year, now.month, 5),
        status: 'Paid',
        paymentMethod: 'Cash',
      ),
      RentPayment(
        id: '4',
        tenantId: '4',
        tenantName: 'Zanele Khumalo',
        room: 'D03',
        amount: 3400.00,
        dueDate: DateTime(now.year, now.month, 1),
        paidDate: null,
        status: 'Due',
        paymentMethod: null,
      ),
      RentPayment(
        id: '5',
        tenantId: '5',
        tenantName: 'David Smith',
        room: 'A08',
        amount: 3600.00,
        dueDate: DateTime(now.year, now.month, 1),
        paidDate: DateTime(now.year, now.month, 2),
        status: 'Paid',
        paymentMethod: 'EFT',
      ),
    ];
  }

  static Map<String, dynamic> getFinancialSummary(List<RentPayment> payments) {
    final totalDue = payments.fold(0.0, (sum, payment) => sum + payment.amount);
    final collected = payments
        .where((payment) => payment.status == 'Paid')
        .fold(0.0, (sum, payment) => sum + payment.amount);
    final outstanding = payments
        .where((payment) => payment.status != 'Paid')
        .fold(0.0, (sum, payment) => sum + payment.amount);
    final collectionRate = totalDue > 0 ? (collected / totalDue) * 100 : 0;

    return {
      'totalDue': totalDue,
      'collected': collected,
      'outstanding': outstanding,
      'collectionRate': collectionRate,
      'paidCount': payments.where((p) => p.status == 'Paid').length,
      'lateCount': payments.where((p) => p.status == 'Late').length,
      'dueCount': payments.where((p) => p.status == 'Due').length,
    };
  }
}