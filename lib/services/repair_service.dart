import '../models/repair_request.dart';

class RepairService {
  static List<RepairRequest> getSampleRepairRequests() {
    final now = DateTime.now();
    
    return [
      RepairRequest(
        id: '1',
        tenantId: '3',
        tenantName: 'Thabo Nkosi',
        room: 'C07',
        property: 'Student Haven 2',
        issue: 'Leaking Tap',
        description: 'Kitchen tap is leaking continuously, wasting water.',
        status: 'Pending',
        submittedDate: DateTime(now.year, now.month, now.day - 2),
        priority: 'Medium',
      ),
      RepairRequest(
        id: '2',
        tenantId: '1',
        tenantName: 'John Mokoena',
        room: 'A12',
        property: 'Student Haven 1',
        issue: 'Broken Window',
        description: 'Bedroom window won\'t close properly, security concern.',
        status: 'In Progress',
        submittedDate: DateTime(now.year, now.month, now.day - 5),
        assignedTechnician: 'Mike Johnson',
        technicianNotes: 'Parts ordered, will complete by Friday.',
        priority: 'High',
      ),
      RepairRequest(
        id: '3',
        tenantId: '4',
        tenantName: 'Zanele Khumalo',
        room: 'D03',
        property: 'Student Haven 1',
        issue: 'Electrical Outlet',
        description: 'Power outlet in living room not working.',
        status: 'Completed',
        submittedDate: DateTime(now.year, now.month, now.day - 7),
        completedDate: DateTime(now.year, now.month, now.day - 1),
        assignedTechnician: 'Sarah Wilson',
        technicianNotes: 'Replaced faulty outlet, tested and working.',
        priority: 'Medium',
      ),
      RepairRequest(
        id: '4',
        tenantId: '2',
        tenantName: 'Lerato Dlamini',
        room: 'B05',
        property: 'Student Haven 1',
        issue: 'No Hot Water',
        description: 'No hot water in bathroom for 2 days.',
        status: 'Pending',
        submittedDate: DateTime(now.year, now.month, now.day - 1),
        priority: 'High',
      ),
      RepairRequest(
        id: '5',
        tenantId: '5',
        tenantName: 'David Smith',
        room: 'A08',
        property: 'Student Haven 2',
        issue: 'Carpet Cleaning',
        description: 'Carpet needs professional cleaning, stains from previous tenant.',
        status: 'Pending',
        submittedDate: DateTime(now.year, now.month, now.day - 3),
        priority: 'Low',
      ),
    ];
  }

  static List<String> getTechnicians() {
    return [
      'Mike Johnson',
      'Sarah Wilson',
      'James Brown',
      'Lisa Davis',
      'Robert Miller'
    ];
  }

  static List<String> getPriorityOptions() {
    return ['Low', 'Medium', 'High', 'Emergency'];
  }

  static List<String> getRoomOptions() {
    return ['A01', 'A02', 'A03', 'A04', 'A05', 'A06', 'A07', 'A08', 'A09', 'A10', 'A11', 'A12',
            'B01', 'B02', 'B03', 'B04', 'B05', 'B06', 'B07', 'B08', 'B09', 'B10',
            'C01', 'C02', 'C03', 'C04', 'C05', 'C06', 'C07', 'C08', 'C09', 'C10',
            'D01', 'D02', 'D03', 'D04', 'D05', 'D06', 'D07', 'D08'];
  }

  static Map<String, int> getRepairStats(List<RepairRequest> repairs) {
    return {
      'total': repairs.length,
      'pending': repairs.where((r) => r.status == 'Pending').length,
      'inProgress': repairs.where((r) => r.status == 'In Progress').length,
      'completed': repairs.where((r) => r.status == 'Completed').length,
      'overdue': repairs.where((r) => r.isOverdue).length,
    };
  }
}