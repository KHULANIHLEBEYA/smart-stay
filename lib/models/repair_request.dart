class RepairRequest {
  final String id;
  final String tenantId;
  final String tenantName;
  final String room;
  final String property;
  final String issue;
  final String description;
  final String status; // Pending, In Progress, Completed
  final DateTime submittedDate;
  final DateTime? completedDate;
  final String? assignedTechnician;
  final String? technicianNotes;
  final String? photoUrl;
  final String priority; // Low, Medium, High, Emergency

  RepairRequest({
    required this.id,
    required this.tenantId,
    required this.tenantName,
    required this.room,
    required this.property,
    required this.issue,
    required this.description,
    required this.status,
    required this.submittedDate,
    this.completedDate,
    this.assignedTechnician,
    this.technicianNotes,
    this.photoUrl,
    required this.priority,
  });

  // Helper to check if request is overdue (more than 7 days for non-emergency)
  bool get isOverdue {
    if (status == 'Completed') return false;
    
    final daysOpen = DateTime.now().difference(submittedDate).inDays;
    
    switch (priority.toLowerCase()) {
      case 'emergency':
        return daysOpen > 1;
      case 'high':
        return daysOpen > 3;
      case 'medium':
        return daysOpen > 7;
      case 'low':
        return daysOpen > 14;
      default:
        return daysOpen > 7;
    }
  }

  // Helper to get days open
  int get daysOpen {
    return DateTime.now().difference(submittedDate).inDays;
  }
}