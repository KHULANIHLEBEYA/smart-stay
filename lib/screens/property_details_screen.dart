import 'package:flutter/material.dart';
import '../models/property.dart';
import '../helpers/property_helper.dart';

class PropertyDetailsScreen extends StatelessWidget {
  final Property property;

  const PropertyDetailsScreen({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    final occupancyColor = PropertyHelper.getOccupancyColor(property);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Property Details'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF333333),
        elevation: 1,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: Color(0xFF2E86AB)),
            onPressed: () {
              _showEditDialog(context);
            },
          ),
        ],
      ),
      body: SafeArea( // Added SafeArea to prevent overflow
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Property Header
              _buildPropertyHeader(),
              const SizedBox(height: 24),
              
              // Key Statistics - Made responsive
              _buildKeyStatistics(occupancyColor, context),
              const SizedBox(height: 24),
              
              // Financial Information
              _buildFinancialInfo(),
              const SizedBox(height: 24),
              
              // Features & Utilities
              _buildFeaturesAndUtilities(),
              const SizedBox(height: 24),
              
              // Description
              _buildDescription(),
              
              const SizedBox(height: 24),
              
              // Action Buttons
              _buildActionButtons(context),
              
              const SizedBox(height: 20), // Extra padding at bottom
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPropertyHeader() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16), // Reduced padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              property.name,
              style: const TextStyle(
                fontSize: 20, // Reduced font size
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
              maxLines: 2, // Prevent text overflow
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Text(
              property.address,
              style: const TextStyle(
                fontSize: 14, // Reduced font size
                color: Color(0xFF666666),
              ),
              maxLines: 2, // Prevent text overflow
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeyStatistics(Color occupancyColor, BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16), // Reduced padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Key Statistics',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 16),
            // Responsive layout for statistics
            if (isSmallScreen) ...[
              // Vertical layout for very small screens
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatCircle('Total Rooms', property.totalRooms.toString(), const Color(0xFF2E86AB), isSmallScreen),
                      _buildStatCircle('Occupied', property.occupiedRooms.toString(), const Color(0xFF4CAF50), isSmallScreen),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatCircle('Vacant', property.vacantRooms.toString(), const Color(0xFFFF9800), isSmallScreen),
                      _buildStatCircle('Occupancy', '${property.occupancyRate.toStringAsFixed(1)}%', occupancyColor, isSmallScreen),
                    ],
                  ),
                ],
              ),
            ] else ...[
              // Horizontal layout for normal screens
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatCircle('Total Rooms', property.totalRooms.toString(), const Color(0xFF2E86AB), isSmallScreen),
                  _buildStatCircle('Occupied', property.occupiedRooms.toString(), const Color(0xFF4CAF50), isSmallScreen),
                  _buildStatCircle('Vacant', property.vacantRooms.toString(), const Color(0xFFFF9800), isSmallScreen),
                  _buildStatCircle('Occupancy', '${property.occupancyRate.toStringAsFixed(1)}%', occupancyColor, isSmallScreen),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatCircle(String label, String value, Color color, bool isSmall) {
    final size = isSmall ? 50.0 : 60.0;
    final fontSize = isSmall ? 12.0 : 14.0;
    final labelSize = isSmall ? 10.0 : 12.0;
    
    return Column(
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(size / 2),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Center(
            child: Text(
              value,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: size + 20, // Give some extra width for text
          child: Text(
            label,
            style: TextStyle(
              fontSize: labelSize,
              color: const Color(0xFF666666),
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ),
      ],
    );
  }

  Widget _buildFinancialInfo() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16), // Reduced padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Financial Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 16),
            _buildFinancialItem('Monthly Rent per Room', 'R${property.monthlyRent.toStringAsFixed(0)}'),
            _buildFinancialItem('Monthly Revenue', PropertyHelper.formatCurrency(property.monthlyRevenue)),
            _buildFinancialItem('Annual Revenue', PropertyHelper.formatCurrency(property.annualRevenue)),
            _buildFinancialItem('Purchase Price', PropertyHelper.formatCurrency(property.purchasePrice)),
            _buildFinancialItem('Current Value', PropertyHelper.formatCurrency(property.currentValue)),
            _buildFinancialItem('Value Appreciation', 
                '${PropertyHelper.formatCurrency(property.valueAppreciation)} (${property.appreciationPercentage.toStringAsFixed(1)}%)'),
          ],
        ),
      ),
    );
  }

  Widget _buildFinancialItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF666666),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Color(0xFF333333),
              ),
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesAndUtilities() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16), // Reduced padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Features & Utilities',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 16),
            
            // Utilities
            const Text(
              'Utilities Included:',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6, // Reduced spacing
              runSpacing: 6,
              children: property.utilities.map((utility) => _buildFeatureChip(utility)).toList(),
            ),
            
            const SizedBox(height: 16),
            
            // Features
            const Text(
              'Property Features:',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6, // Reduced spacing
              runSpacing: 6,
              children: property.features.map((feature) => _buildFeatureChip(feature)).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), // Reduced padding
      decoration: BoxDecoration(
        color: const Color(0xFF2E86AB).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF2E86AB),
          fontWeight: FontWeight.w500,
          fontSize: 12, // Smaller font
        ),
      ),
    );
  }

  Widget _buildDescription() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16), // Reduced padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Property Description',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              property.description ?? 'No description available.',
              style: const TextStyle(
                color: Color(0xFF666666),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              _showRoomsDialog(context);
            },
            icon: const Icon(Icons.meeting_room, size: 18),
            label: const Text(
              'View Rooms',
              style: TextStyle(fontSize: 14), // Smaller font
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E86AB),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {
              _showDocumentsDialog(context);
            },
            icon: const Icon(Icons.description, size: 18),
            label: const Text(
              'Documents',
              style: TextStyle(fontSize: 14), // Smaller font
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF2E86AB),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              side: const BorderSide(color: Color(0xFF2E86AB)),
            ),
          ),
        ),
      ],
    );
  }

  void _showEditDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Edit Property'),
          content: const Text('Property editing functionality will be implemented in the next update.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _showRoomsDialog(BuildContext context) {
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
                _buildRoomStats('Occupancy Rate', '${property.occupancyRate.toStringAsFixed(1)}%'),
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

  void _showDocumentsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Property Documents'),
          content: const Text('Document management feature will be implemented in the next update.'),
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
}