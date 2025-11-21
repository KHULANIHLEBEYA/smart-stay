import 'package:flutter/material.dart';
import '../models/property.dart';
import '../services/property_service.dart';
import '../helpers/property_helper.dart';
import '../widgets/property_card.dart';
import 'property_details_screen.dart';

class PropertyScreen extends StatefulWidget {
  const PropertyScreen({super.key});

  @override
  State<PropertyScreen> createState() => _PropertyScreenState();
}

class _PropertyScreenState extends State<PropertyScreen> {
  final List<Property> _properties = PropertyService.getSampleProperties();
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final portfolioSummary = PropertyService.getPortfolioSummary(_properties);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Property Management'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF333333),
        elevation: 1,
      ),
      body: CustomScrollView(
        slivers: [
          // Portfolio Summary
          SliverToBoxAdapter(
            child: _buildPortfolioSummary(portfolioSummary),
          ),
          
          // Search and Filters
          SliverToBoxAdapter(
            child: _buildSearchAndFilters(),
          ),
          
          // Properties List or Empty State
          _properties.isEmpty
              ? SliverToBoxAdapter(
                  child: _buildEmptyState(),
                )
              : SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final property = _properties[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: PropertyCard(
                            property: property,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PropertyDetailsScreen(property: property),
                                ),
                              );
                            },
                            onViewRooms: () {
                              _showRoomsDialog(property);
                            },
                            onEdit: () {
                              _showEditPropertyDialog(property);
                            },
                          ),
                        );
                      },
                      childCount: _properties.length,
                    ),
                  ),
                ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddPropertyDialog,
        backgroundColor: const Color(0xFF2E86AB),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildPortfolioSummary(Map<String, dynamic> summary) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text(
            'Portfolio Overview',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 2.2,
            children: [
              _buildPortfolioItem('Properties', summary['totalProperties'].toString(), Icons.apartment, const Color(0xFF2E86AB)),
              _buildPortfolioItem('Total Rooms', summary['totalRooms'].toString(), Icons.meeting_room, const Color(0xFF4CAF50)),
              _buildPortfolioItem('Occupancy', '${summary['overallOccupancy'].toStringAsFixed(1)}%', Icons.people, const Color(0xFFFF9800)),
              _buildPortfolioItem('Monthly Revenue', PropertyHelper.formatCurrency(summary['monthlyRevenue']), Icons.attach_money, const Color(0xFF9C27B0)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPortfolioItem(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, color: color, size: 14),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF666666),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    return Container(
      width: double.infinity,
      color: Colors.grey[50],
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: 'Search properties...',
                prefixIcon: Icon(Icons.search, color: Color(0xFF666666), size: 18),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          // Filter Chips
          SizedBox(
            height: 32,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildFilterChip('All'),
                _buildFilterChip('High Occupancy'),
                _buildFilterChip('Medium Occupancy'),
                _buildFilterChip('Low Occupancy'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilter == label;
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: FilterChip(
        label: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
          ),
        ),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _selectedFilter = selected ? label : 'All';
          });
        },
        backgroundColor: Colors.white,
        selectedColor: const Color(0xFF2E86AB),
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : const Color(0xFF666666),
        ),
        side: BorderSide(
          color: isSelected ? const Color(0xFF2E86AB) : const Color(0xFFDDDDDD),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      ),
    );
  }

  Widget _buildEmptyState() {
    return SizedBox(
      height: 300,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.apartment_outlined,
                size: 48,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              const Text(
                'No Properties Found',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF666666),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Tap + to add your first property',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF999999),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showRoomsDialog(Property property) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Rooms - ${property.name}'),
          content: SizedBox(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildRoomStats('Total Rooms', property.totalRooms.toString()),
                _buildRoomStats('Occupied Rooms', property.occupiedRooms.toString()),
                _buildRoomStats('Vacant Rooms', property.vacantRooms.toString()),
                const SizedBox(height: 16),
                const Text(
                  'Room management feature will be implemented in the next update.',
                  style: TextStyle(color: Color(0xFF666666)),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildRoomStats(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFF333333),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF666666),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddPropertyDialog() {
    _showPropertyForm();
  }

  void _showEditPropertyDialog(Property property) {
    _showPropertyForm(property: property);
  }

  void _showPropertyForm({Property? property}) {
    final isEditing = property != null;
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(isEditing ? 'Edit Property' : 'Add New Property'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children: const [
                Text(
                  'Property form functionality will be implemented in the next update.',
                  style: TextStyle(color: Color(0xFF666666)),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(isEditing ? 'Property updated!' : 'Property added!'),
                    backgroundColor: const Color(0xFF4CAF50),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E86AB),
              ),
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}