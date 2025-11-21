import 'package:flutter/material.dart';
import '../models/tenant.dart';
import '../helpers/tenant_helper.dart';

class TenantCard extends StatelessWidget {
  final Tenant tenant;
  final VoidCallback onTap;

  const TenantCard({
    super.key,
    required this.tenant,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = TenantHelper.getStatusColor(tenant);
    final statusIcon = TenantHelper.getStatusIcon(tenant);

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
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top row - Avatar, Name, Status, Rent
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Avatar
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.person,
                      color: statusColor,
                      size: 20,
                    ),
                  ),
                  
                  const SizedBox(width: 12),
                  
                  // Name and basic info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tenant.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF333333),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Room ${tenant.room} • ${tenant.property}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF666666),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(width: 8),
                  
                  // Rent and status column
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'R${tenant.rentAmount.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2E86AB),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              statusIcon,
                              color: statusColor,
                              size: 10,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              tenant.status,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: statusColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              
              const SizedBox(height: 8),
              
              // Middle row - Lease info
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      color: Colors.grey[600],
                      size: 12,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        'Lease ends: ${TenantHelper.formatDate(tenant.leaseEnd)}',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey[600],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 8),
              
              // Bottom row - Contact and actions
              Row(
                children: [
                  // Phone
                  Expanded(
                    child: Row(
                      children: [
                        Icon(
                          Icons.phone,
                          color: Colors.grey[600],
                          size: 12,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            tenant.phone,
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(width: 8),
                  
                  // Action buttons
                  SizedBox(
                    height: 28,
                    child: OutlinedButton(
                      onPressed: () {
                        // Add contact functionality
                        _showContactOptions(context);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF2E86AB),
                        side: const BorderSide(color: Color(0xFF2E86AB)),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text(
                        'Contact',
                        style: TextStyle(fontSize: 11),
                      ),
                    ),
                  ),
                  
                  const SizedBox(width: 4),
                  
                  // More options
                  SizedBox(
                    height: 28,
                    width: 28,
                    child: IconButton(
                      onPressed: () {
                        _showOptionsMenu(context);
                      },
                      icon: Icon(
                        Icons.more_vert,
                        color: Colors.grey[600],
                        size: 16,
                      ),
                      style: IconButton.styleFrom(
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showContactOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.phone, color: Color(0xFF2E86AB)),
                title: const Text('Call Tenant'),
                onTap: () {
                  Navigator.pop(context);
                  // Implement call functionality
                },
              ),
              ListTile(
                leading: const Icon(Icons.message, color: Color(0xFF2E86AB)),
                title: const Text('Send SMS'),
                onTap: () {
                  Navigator.pop(context);
                  // Implement SMS functionality
                },
              ),
              ListTile(
                leading: const Icon(Icons.email, color: Color(0xFF2E86AB)),
                title: const Text('Send Email'),
                onTap: () {
                  Navigator.pop(context);
                  // Implement email functionality
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showOptionsMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.edit, color: Color(0xFF666666)),
                title: const Text('Edit Tenant'),
                onTap: () {
                  Navigator.pop(context);
                  // Implement edit functionality
                },
              ),
              ListTile(
                leading: const Icon(Icons.receipt, color: Color(0xFF666666)),
                title: const Text('View Payments'),
                onTap: () {
                  Navigator.pop(context);
                  // Implement payments view
                },
              ),
              ListTile(
                leading: const Icon(Icons.assignment, color: Color(0xFF666666)),
                title: const Text('View Lease'),
                onTap: () {
                  Navigator.pop(context);
                  // Implement lease view
                },
              ),
              ListTile(
                leading: const Icon(Icons.note_add, color: Color(0xFF666666)),
                title: const Text('Add Note'),
                onTap: () {
                  Navigator.pop(context);
                  // Implement add note
                },
              ),
            ],
          ),
        );
      },
    );
  }
}