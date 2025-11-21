import '../models/tenant.dart';

class TenantService {
  static List<Tenant> getSampleTenants() {
    return [
      Tenant(
        id: '1',
        name: 'John Mokoena',
        room: 'A12',
        leaseEnd: DateTime(2025, 11, 30),
        status: 'Active',
        phone: '+27 71 234 5678',
        email: 'john.mokoena@email.com',
        rentAmount: 3500.00,
        moveInDate: DateTime(2023, 1, 15),
        property: 'Student Haven 1',
      ),
      Tenant(
        id: '2',
        name: 'Lerato Dlamini',
        room: 'B05',
        leaseEnd: DateTime(2025, 8, 15),
        status: 'Late',
        phone: '+27 82 345 6789',
        email: 'lerato.d@email.com',
        rentAmount: 3200.00,
        moveInDate: DateTime(2023, 3, 1),
        property: 'Student Haven 1',
      ),
      Tenant(
        id: '3',
        name: 'Thabo Nkosi',
        room: 'C07',
        leaseEnd: DateTime(2025, 12, 31),
        status: 'Active',
        phone: '+27 83 456 7890',
        email: 'thabo.nkosi@email.com',
        rentAmount: 3800.00,
        moveInDate: DateTime(2023, 2, 10),
        property: 'Student Haven 2',
      ),
      Tenant(
        id: '4',
        name: 'Zanele Khumalo',
        room: 'D03',
        leaseEnd: DateTime(2025, 6, 30),
        status: 'Active',
        phone: '+27 74 567 8901',
        email: 'zanele.k@email.com',
        rentAmount: 3400.00,
        moveInDate: DateTime(2023, 4, 20),
        property: 'Student Haven 1',
      ),
      Tenant(
        id: '5',
        name: 'David Smith',
        room: 'A08',
        leaseEnd: DateTime(2025, 9, 15),
        status: 'Vacant',
        phone: '+27 76 678 9012',
        email: 'david.smith@email.com',
        rentAmount: 3600.00,
        moveInDate: DateTime(2023, 5, 5),
        property: 'Student Haven 2',
      ),
    ];
  }

  static List<Tenant> searchTenants(List<Tenant> tenants, String query) {
    if (query.isEmpty) return tenants;
    
    return tenants.where((tenant) {
      return tenant.name.toLowerCase().contains(query.toLowerCase()) ||
             tenant.room.toLowerCase().contains(query.toLowerCase()) ||
             tenant.property.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }
}