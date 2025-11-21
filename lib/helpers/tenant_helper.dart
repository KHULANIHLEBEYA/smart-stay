import 'package:flutter/material.dart';
import '../models/tenant.dart';

class TenantHelper {
  static Color getStatusColor(Tenant tenant) {
    switch (tenant.status.toLowerCase()) {
      case 'active':
        return const Color(0xFF4CAF50);
      case 'late':
        return const Color(0xFFFF9800);
      case 'vacant':
        return const Color(0xFFF44336);
      default:
        return const Color(0xFF666666);
    }
  }

  static IconData getStatusIcon(Tenant tenant) {
    switch (tenant.status.toLowerCase()) {
      case 'active':
        return Icons.check_circle;
      case 'late':
        return Icons.warning;
      case 'vacant':
        return Icons.cancel;
      default:
        return Icons.help;
    }
  }

  static String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}