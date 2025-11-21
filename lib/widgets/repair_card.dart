import 'package:flutter/material.dart';
import '../models/repair_request.dart';
import '../helpers/repair_helper.dart';

class RepairCard extends StatelessWidget {
  final RepairRequest repair;
  final VoidCallback onTap;
  final VoidCallback? onAssign;
  final VoidCallback? onComplete;

  const RepairCard({
    super.key,
    required this.repair,
    required this.onTap,
    this.onAssign,
    this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = RepairHelper.getStatusColor(repair);
    final priorityColor = RepairHelper.getPriorityColor(repair);
    final statusIcon = RepairHelper.getStatusIcon(repair);
    final priorityIcon = RepairHelper.getPriorityIcon(repair);

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          repair.issue,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF333333),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Room ${repair.room} • ${repair.property}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF666666),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          statusIcon,
                          color: statusColor,
                          size: 12,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          repair.status,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: statusColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Description
              Text(
                repair.description,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF666666),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 12),

              // Details Row
              Row(
                children: [
                  // Priority
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: priorityColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          priorityIcon,
                          color: priorityColor,
                          size: 12,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          repair.priority,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: priorityColor,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 8),

                  // Submitted Date
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E86AB).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.calendar_today,
                          color: Color(0xFF2E86AB),
                          size: 12,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          RepairHelper.getDurationText(repair),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF2E86AB),
                          ),
                        ),
                      ],
                    ),
                  ),

                  if (repair.isOverdue) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF44336).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.warning,
                            color: Color(0xFFF44336),
                            size: 12,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Overdue',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFFF44336),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),

              const SizedBox(height: 12),

              // Assigned Technician & Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      repair.assignedTechnician != null
                          ? 'Assigned to: ${repair.assignedTechnician}'
                          : 'Not assigned',
                      style: TextStyle(
                        fontSize: 12,
                        color: repair.assignedTechnician != null
                            ? const Color(0xFF4CAF50)
                            : const Color(0xFF666666),
                        fontWeight: repair.assignedTechnician != null
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ),

                  // Action Buttons
                  if (repair.status != 'Completed') ...[
                    if (repair.assignedTechnician == null && onAssign != null)
                      ElevatedButton(
                        onPressed: onAssign,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2E86AB),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: const Text(
                          'Assign',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    
                    if (repair.assignedTechnician != null && onComplete != null)
                      ElevatedButton(
                        onPressed: onComplete,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4CAF50),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: const Text(
                          'Complete',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}