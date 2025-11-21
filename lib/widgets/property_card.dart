import 'package:flutter/material.dart';
import '../models/property.dart';
import '../helpers/property_helper.dart';

class PropertyCard extends StatelessWidget {
  final Property property;
  final VoidCallback onTap;
  final VoidCallback onViewRooms;
  final VoidCallback onEdit;

  const PropertyCard({
    super.key,
    required this.property,
    required this.onTap,
    required this.onViewRooms,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final occupancyColor = PropertyHelper.getOccupancyColor(property);
    final screenWidth = MediaQuery.of(context).size.width;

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
              // Header Row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          property.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF333333),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          property.address,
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
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: occupancyColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '${property.occupancyRate.toStringAsFixed(0)}%',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: occupancyColor,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Quick Stats - Simplified for mobile
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildMobileStatItem('Total', property.totalRooms.toString()),
                  _buildMobileStatItem('Occupied', property.occupiedRooms.toString()),
                  _buildMobileStatItem('Vacant', property.vacantRooms.toString()),
                ],
              ),

              const SizedBox(height: 8),

              // Occupancy Bar
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LinearProgressIndicator(
                    value: property.occupancyRate / 100,
                    backgroundColor: const Color(0xFFE0E0E0),
                    valueColor: AlwaysStoppedAnimation<Color>(occupancyColor),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${property.occupancyStatus} • ${property.occupancyRate.toStringAsFixed(1)}%',
                    style: TextStyle(
                      fontSize: 10,
                      color: occupancyColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Financial Info - Single line for mobile
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E86AB).withOpacity(0.05),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'R${property.monthlyRent.toStringAsFixed(0)}/room',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2E86AB),
                      ),
                    ),
                    Text(
                      PropertyHelper.formatCurrency(property.monthlyRevenue),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF4CAF50),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // Action Buttons - Stacked on mobile
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 32,
                      child: OutlinedButton(
                        onPressed: onViewRooms,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF2E86AB),
                          side: const BorderSide(color: Color(0xFF2E86AB)),
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: const Text(
                          'Rooms',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SizedBox(
                      height: 32,
                      child: OutlinedButton(
                        onPressed: onEdit,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF666666),
                          side: const BorderSide(color: Color(0xFF666666)),
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: const Text(
                          'Edit',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    height: 32,
                    child: IconButton(
                      onPressed: () {
                        // Show options menu
                        _showOptionsMenu(context);
                      },
                      icon: const Icon(Icons.more_vert, size: 16),
                      style: IconButton.styleFrom(
                        padding: const EdgeInsets.all(4),
                        backgroundColor: Colors.grey[100],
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

  Widget _buildMobileStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Color(0xFF333333),
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: Color(0xFF666666),
          ),
        ),
      ],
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
                leading: const Icon(Icons.meeting_room, color: Color(0xFF2E86AB)),
                title: const Text('View Rooms'),
                onTap: () {
                  Navigator.pop(context);
                  onViewRooms();
                },
              ),
              ListTile(
                leading: const Icon(Icons.edit, color: Color(0xFF666666)),
                title: const Text('Edit Property'),
                onTap: () {
                  Navigator.pop(context);
                  onEdit();
                },
              ),
              ListTile(
                leading: const Icon(Icons.description, color: Color(0xFF666666)),
                title: const Text('View Documents'),
                onTap: () {
                  Navigator.pop(context);
                  // Add document view functionality
                },
              ),
            ],
          ),
        );
      },
    );
  }
}