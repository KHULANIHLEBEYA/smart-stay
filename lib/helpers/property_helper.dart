import 'package:flutter/material.dart';
import '../models/property.dart';

class PropertyHelper {
  static String formatCurrency(double amount) {
    if (amount >= 1000000) {
      return 'R${(amount / 1000000).toStringAsFixed(1)}M';
    } else if (amount >= 1000) {
      return 'R${(amount / 1000).toStringAsFixed(1)}K';
    }
    return 'R${amount.toStringAsFixed(0)}';
  }

  static String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  static Color getOccupancyColor(Property property) {
    final rate = property.occupancyRate;
    if (rate >= 80) return const Color(0xFF4CAF50);
    if (rate >= 50) return const Color(0xFFFF9800);
    return const Color(0xFFF44336);
  }

  static Color getOccupancyColorFromRate(double occupancyRate) {
    if (occupancyRate >= 80) return const Color(0xFF4CAF50);
    if (occupancyRate >= 50) return const Color(0xFFFF9800);
    return const Color(0xFFF44336);
  }

  static String getOccupancyStatus(double occupancyRate) {
    if (occupancyRate >= 80) return 'High';
    if (occupancyRate >= 50) return 'Medium';
    return 'Low';
  }

  static String getOccupancyText(Property property) {
    return '${property.occupiedRooms}/${property.totalRooms} (${property.occupancyRate.toStringAsFixed(1)}%)';
  }
}