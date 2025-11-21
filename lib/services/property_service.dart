import '../models/property.dart';

class PropertyService {
  static List<Property> getSampleProperties() {
    final now = DateTime.now();
    
    return [
      Property(
        id: '1',
        name: 'Student Haven 1',
        address: '25 Union Street, Pretoria 0002',
        description: 'Modern student accommodation with high-speed internet and weekly cleaning services. Perfect for university students.',
        monthlyRent: 3500.00,
        totalRooms: 12,
        occupiedRooms: 10,
        purchasePrice: 2800000.00,
        currentValue: 4200000.00,
        utilities: ['Water', 'Electricity', 'Internet', 'Cleaning'],
        features: ['Security', 'Study Room', 'Laundry', 'Common Area'],
        imageUrl: null,
        createdAt: DateTime(2018, 5, 15),
        updatedAt: now,
      ),
      Property(
        id: '2',
        name: 'Student Haven 2',
        address: '18 Science Road, Hatfield 0083',
        description: 'Newly renovated building with modern finishes. Close to campus and shopping centers.',
        monthlyRent: 3800.00,
        totalRooms: 8,
        occupiedRooms: 6,
        purchasePrice: 3200000.00,
        currentValue: 3800000.00,
        utilities: ['Water', 'Electricity', 'Internet'],
        features: ['Parking', 'Garden', 'Security'],
        imageUrl: null,
        createdAt: DateTime(2020, 2, 10),
        updatedAt: now,
      ),
      Property(
        id: '3',
        name: 'Garden Apartments',
        address: '7 Greenfield Avenue, Brooklyn 0181',
        description: 'Quiet suburban apartments with beautiful garden views. Ideal for working professionals.',
        monthlyRent: 4200.00,
        totalRooms: 6,
        occupiedRooms: 4,
        purchasePrice: 2200000.00,
        currentValue: 2800000.00,
        utilities: ['Water', 'Electricity', 'Parking'],
        features: ['Garden', 'Parking', 'Pet Friendly'],
        imageUrl: null,
        createdAt: DateTime(2019, 8, 22),
        updatedAt: now,
      ),
      Property(
        id: '4',
        name: 'City View Towers',
        address: '45 Main Street, Arcadia 0083',
        description: 'Luxury high-rise with panoramic city views. Premium amenities and 24/7 security.',
        monthlyRent: 5000.00,
        totalRooms: 20,
        occupiedRooms: 18,
        purchasePrice: 8500000.00,
        currentValue: 12500000.00,
        utilities: ['Water', 'Electricity', 'Internet', 'Gym', 'Parking'],
        features: ['Gym', 'Pool', 'Concierge', 'Security', 'Parking'],
        imageUrl: null,
        createdAt: DateTime(2017, 11, 5),
        updatedAt: now,
      ),
    ];
  }

  static List<String> getUtilityOptions() {
    return [
      'Water',
      'Electricity',
      'Internet',
      'Cleaning',
      'Parking',
      'Gym',
      'Security',
      'Gardening',
      'Pool',
      'Laundry'
    ];
  }

  static List<String> getFeatureOptions() {
    return [
      'Security',
      'Parking',
      'Garden',
      'Pool',
      'Gym',
      'Study Room',
      'Common Area',
      'Laundry',
      'Pet Friendly',
      'Concierge',
      'Balcony',
      'Air Conditioning'
    ];
  }

  static Map<String, dynamic> getPortfolioSummary(List<Property> properties) {
    final totalProperties = properties.length;
    final totalRooms = properties.fold(0, (sum, property) => sum + property.totalRooms);
    final occupiedRooms = properties.fold(0, (sum, property) => sum + property.occupiedRooms);
    final totalValue = properties.fold(0.0, (sum, property) => sum + property.currentValue);
    final monthlyRevenue = properties.fold(0.0, (sum, property) => sum + property.monthlyRevenue);
    final annualRevenue = monthlyRevenue * 12;
    final overallOccupancy = totalRooms > 0 ? (occupiedRooms / totalRooms) * 100 : 0;

    return {
      'totalProperties': totalProperties,
      'totalRooms': totalRooms,
      'occupiedRooms': occupiedRooms,
      'vacantRooms': totalRooms - occupiedRooms,
      'totalValue': totalValue,
      'monthlyRevenue': monthlyRevenue,
      'annualRevenue': annualRevenue,
      'overallOccupancy': overallOccupancy,
    };
  }

  static List<Property> searchProperties(List<Property> properties, String query) {
    if (query.isEmpty) return properties;
    
    return properties.where((property) {
      return property.name.toLowerCase().contains(query.toLowerCase()) ||
             property.address.toLowerCase().contains(query.toLowerCase()) ||
             property.features.any((feature) => feature.toLowerCase().contains(query.toLowerCase())) ||
             property.utilities.any((utility) => utility.toLowerCase().contains(query.toLowerCase()));
    }).toList();
  }

  static List<Property> filterByOccupancy(List<Property> properties, String filter) {
    switch (filter.toLowerCase()) {
      case 'high occupancy':
        return properties.where((property) => property.occupancyRate >= 80).toList();
      case 'medium occupancy':
        return properties.where((property) => property.occupancyRate >= 50 && property.occupancyRate < 80).toList();
      case 'low occupancy':
        return properties.where((property) => property.occupancyRate < 50).toList();
      default:
        return properties;
    }
  }
}