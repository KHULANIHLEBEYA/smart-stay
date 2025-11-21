import 'package:flutter/material.dart';
import '../models/repair_request.dart';

class RepairHelper {
  static Color getStatusColor(RepairRequest repair) {
    switch (repair.status.toLowerCase()) {
      case 'pending':
        return const Color(0xFFFF9800);
      case 'in progress':
        return const Color(0xFF2196F3);
      case 'completed':
        return const Color(0xFF4CAF50);
      default:
        return const Color(0xFF666666);
    }
  }

  static Color getPriorityColor(RepairRequest repair) {
    switch (repair.priority.toLowerCase()) {
      case 'emergency':
        return const Color(0xFFF44336);
      case 'high':
        return const Color(0xFFFF9800);
      case 'medium':
        return const Color(0xFF2196F3);
      case 'low':
        return const Color(0xFF4CAF50);
      default:
        return const Color(0xFF666666);
    }
  }

  static IconData getStatusIcon(RepairRequest repair) {
    switch (repair.status.toLowerCase()) {
      case 'pending':
        return Icons.pending;
      case 'in progress':
        return Icons.build;
      case 'completed':
        return Icons.check_circle;
      default:
        return Icons.help;
    }
  }

  static IconData getPriorityIcon(RepairRequest repair) {
    switch (repair.priority.toLowerCase()) {
      case 'emergency':
        return Icons.warning;
      case 'high':
        return Icons.error;
      case 'medium':
        return Icons.info;
      case 'low':
        return Icons.low_priority;
      default:
        return Icons.help;
    }
  }

  static String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  static String getDurationText(RepairRequest repair) {
    final days = repair.daysOpen;
    if (days == 0) return 'Today';
    if (days == 1) return '1 day ago';
    return '$days days ago';
  }
}