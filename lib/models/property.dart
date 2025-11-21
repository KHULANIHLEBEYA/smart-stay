import 'package:cloud_firestore/cloud_firestore.dart';

class Property {
  final String id;
  final String name;
  final String address;
  final String description;
  final double monthlyRent;
  final int totalRooms;
  final int occupiedRooms;
  final double purchasePrice;
  final double currentValue;
  final List<String> utilities;
  final List<String> features;
  final String? imageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;

  Property({
    required this.id,
    required this.name,
    required this.address,
    required this.description,
    required this.monthlyRent,
    required this.totalRooms,
    required this.occupiedRooms,
    required this.purchasePrice,
    required this.currentValue,
    required this.utilities,
    required this.features,
    this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  // Getters for calculated fields
  double get monthlyRevenue => monthlyRent * occupiedRooms;
  double get annualRevenue => monthlyRevenue * 12;
  double get occupancyRate =>
      totalRooms > 0 ? (occupiedRooms / totalRooms) * 100 : 0;
  int get vacantRooms => totalRooms - occupiedRooms;
  double get valueAppreciation => currentValue - purchasePrice;
  double get appreciationPercentage =>
      purchasePrice > 0 ? (valueAppreciation / purchasePrice) * 100 : 0;

  String get occupancyStatus {
    if (occupancyRate >= 80) return 'High';
    if (occupancyRate >= 50) return 'Medium';
    return 'Low';
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'description': description,
      'monthlyRent': monthlyRent,
      'totalRooms': totalRooms,
      'occupiedRooms': occupiedRooms,
      'purchasePrice': purchasePrice,
      'currentValue': currentValue,
      'utilities': utilities,
      'features': features,
      'imageUrl': imageUrl,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  factory Property.fromMap(Map<String, dynamic> map, String id) {
    return Property(
      id: id,
      name: map['name'] ?? '',
      address: map['address'] ?? '',
      description: map['description'] ?? '',
      monthlyRent: (map['monthlyRent'] ?? 0).toDouble(),
      totalRooms: ((map['totalRooms'] ?? 0) as num).toInt(),
      occupiedRooms: ((map['occupiedRooms'] ?? 0) as num).toInt(),
      purchasePrice: (map['purchasePrice'] ?? 0).toDouble(),
      currentValue: (map['currentValue'] ?? 0).toDouble(),
      utilities: List<String>.from(map['utilities'] ?? []),
      features: List<String>.from(map['features'] ?? []),
      imageUrl: map['imageUrl'],
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      updatedAt: (map['updatedAt'] as Timestamp).toDate(),
    );
  }
}
