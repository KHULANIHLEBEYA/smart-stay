import 'package:flutter/material.dart';
import '../models/rent_payment.dart';

class RentHelper {
  static Color getStatusColor(RentPayment payment) {
    switch (payment.status.toLowerCase()) {
      case 'paid':
        return const Color(0xFF4CAF50);
      case 'late':
        return const Color(0xFFFF9800);
      case 'due':
        return const Color(0xFFF44336);
      default:
        return const Color(0xFF666666);
    }
  }

  static IconData getStatusIcon(RentPayment payment) {
    switch (payment.status.toLowerCase()) {
      case 'paid':
        return Icons.check_circle;
      case 'late':
        return Icons.warning;
      case 'due':
        return Icons.schedule;
      default:
        return Icons.help;
    }
  }

  static String formatCurrency(double amount) {
    return 'R${amount.toStringAsFixed(2)}';
  }

  static String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  static String getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }
}