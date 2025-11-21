import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/property_provider.dart';
import 'property_form_screen.dart';
import 'tenant_management_screen.dart';
import 'repairs_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final propertyProvider = Provider.of<PropertyProvider>(context);
    final properties = propertyProvider.properties;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          'SmartStay',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Color(0xFF333333),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        actions: [
          // Notification Icon
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Color(0xFF2E86AB)),
            onPressed: () {
              _showNotification(context);
            },
          ),
          // Profile Icon
          IconButton(
            icon: const Icon(Icons.account_circle_outlined, color: Color(0xFF2E86AB)),
            onPressed: () {
              _showProfile(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Card
            _buildWelcomeCard(properties),
            
            const SizedBox(height: 24),
            
            // Overview Section
            _buildOverviewSection(properties),
            
            const SizedBox(height: 24),
            
            // Quick Actions
            _buildQuickActionsSection(context),
            
            const SizedBox(height: 24),
            
            // Recent Activity
            _buildRecentActivitySection(context),
            
            const SizedBox(height: 24),
            
            // Performance Charts Section
            _buildChartsSection(properties),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeCard(List<dynamic> properties) {
    final totalProperties = properties.length;
    final totalRooms = properties.fold<int>(
  0,
  (int sum, property) => sum + (property.totalRooms as int),
);

final occupiedRooms = properties.fold<int>(
  0,
  (int sum, property) => sum + (property.occupiedRooms as int),
);


    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFF2E86AB), Color(0xFF1B6CA8)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome back,',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Edwin Ngwenya!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Managing $totalProperties properties • $occupiedRooms/$totalRooms tenants',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Icon(
              Icons.apartment,
              color: Colors.white,
              size: 30,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewSection(List<dynamic> properties) {
    final totalRooms = properties.fold<int>(
  0,
  (int sum, property) => sum + (property.totalRooms as int),
);

final occupiedRooms = properties.fold<int>(
  0,
  (int sum, property) => sum + (property.occupiedRooms as int),
);

    final monthlyRevenue = properties.fold<double>(0.0, (sum, property) => sum + property.monthlyRevenue);
    final expectedRevenue = properties.fold<double>(0.0, (sum, property) => sum + (property.monthlyRent * property.totalRooms));
    final rentCollectionRate = expectedRevenue > 0 ? (monthlyRevenue / expectedRevenue * 100).round() : 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Property Overview',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF333333),
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.1,
          children: [
            _buildStatCard(
              title: 'Total Tenants',
              value: '$occupiedRooms',
              subtitle: 'Active | ${totalRooms - occupiedRooms} Vacant',
              color: const Color(0xFF2E86AB),
              icon: Icons.people_outline,
              percentage: totalRooms > 0 ? ((occupiedRooms / totalRooms) * 100).round() : 0,
            ),
            _buildStatCard(
              title: 'Rent Collected',
              value: 'R${monthlyRevenue.toStringAsFixed(0)}',
              subtitle: '$rentCollectionRate% of R${expectedRevenue.toStringAsFixed(0)}',
              color: const Color(0xFF4CAF50),
              icon: Icons.attach_money_outlined,
              percentage: rentCollectionRate,
            ),
            _buildStatCard(
              title: 'Pending Repairs',
              value: '3',
              subtitle: 'Open Requests',
              color: const Color(0xFFFF9800),
              icon: Icons.build_outlined,
              percentage: null,
            ),
            _buildStatCard(
              title: 'Check-Outs',
              value: '2',
              subtitle: 'This Week',
              color: const Color(0xFFF44336),
              icon: Icons.calendar_today_outlined,
              percentage: null,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String subtitle,
    required Color color,
    required IconData icon,
    required int? percentage,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                if (percentage != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '$percentage%',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                    ),
                  ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF666666),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF333333),
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 3.2,
          children: [
            _buildActionButton(
              icon: Icons.person_add_alt_1,
              label: 'Add Tenant',
              color: const Color(0xFF2E86AB),
              onTap: () {
                _navigateToAddTenant(context);
              },
            ),
            _buildActionButton(
              icon: Icons.apartment,
              label: 'Add Property',
              color: const Color(0xFF4CAF50),
              onTap: () {
                _navigateToAddProperty(context);
              },
            ),
            _buildActionButton(
              icon: Icons.build_circle,
              label: 'View Repairs',
              color: const Color(0xFFFF9800),
              onTap: () {
                _navigateToRepairs(context);
              },
            ),
            _buildActionButton(
              icon: Icons.campaign,
              label: 'Send Announcement',
              color: const Color(0xFF9C27B0),
              onTap: () {
                _showAnnouncementDialog(context);
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentActivitySection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent Activity',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            TextButton(
              onPressed: () {
                _showAllActivity(context);
              },
              child: const Text(
                'View All',
                style: TextStyle(
                  color: Color(0xFF2E86AB),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Column(
          children: [
            _buildActivityItem(
              context: context,
              icon: Icons.payment,
              title: 'Rent Received',
              subtitle: 'From John Mokoena - Room A12',
              time: '2 hours ago',
              color: const Color(0xFF4CAF50),
              amount: 'R3,500',
              onTap: () => _showPaymentDetails(context),
            ),
            _buildActivityItem(
              context: context,
              icon: Icons.build,
              title: 'Repair Request',
              subtitle: 'Leaking tap in Room C07',
              time: '5 hours ago',
              color: const Color(0xFFFF9800),
              amount: 'Pending',
              onTap: () => _showRepairDetails(context),
            ),
            _buildActivityItem(
              context: context,
              icon: Icons.person,
              title: 'New Tenant',
              subtitle: 'Lerato Dlamini - Room B05',
              time: 'Yesterday',
              color: const Color(0xFF2E86AB),
              amount: 'Active',
              onTap: () => _showTenantDetails(context),
            ),
            _buildActivityItem(
              context: context,
              icon: Icons.warning,
              title: 'Late Payment',
              subtitle: 'Thabo Nkosi - Room D08',
              time: '2 days ago',
              color: const Color(0xFFF44336),
              amount: 'R3,200',
              onTap: () => _showLatePaymentDetails(context),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActivityItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required String time,
    required Color color,
    required String amount,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF333333),
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            color: Color(0xFF666666),
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              amount,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: color,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              time,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF999999),
              ),
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }

  Widget _buildChartsSection(List<dynamic> properties) {
 final totalRooms = properties.fold<int>(
  0,
  (int sum, property) => sum + (property.totalRooms as int),
);

final occupiedRooms = properties.fold<int>(
  0,
  (int sum, property) => sum + (property.occupiedRooms as int),
);

    final occupancyRate = totalRooms > 0 ? ((occupiedRooms / totalRooms) * 100).round() : 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Performance Overview',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF333333),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildChartCard(
                title: 'Occupancy Rate',
                value: '$occupancyRate%',
                subtitle: '$occupiedRooms/$totalRooms rooms filled',
                color: const Color(0xFF2E86AB),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildChartCard(
                title: 'Rent Collection',
                value: '84%',
                subtitle: 'On track for October',
                color: const Color(0xFF4CAF50),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Monthly Performance',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF333333),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                height: 120,
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.bar_chart, color: Color(0xFF2E86AB), size: 40),
                      SizedBox(height: 8),
                      Text(
                        'Charts will be implemented\nwith real data',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF666666),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChartCard({
    required String title,
    required String value,
    required String subtitle,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF666666),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF999999),
            ),
          ),
        ],
      ),
    );
  }

  // ========== FUNCTIONAL QUICK ACTIONS ==========

  void _navigateToAddProperty(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PropertyFormScreen()),
    );
  }

  void _navigateToAddTenant(BuildContext context) {
    // Navigate to Tenant Management screen
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const TenantManagementScreen()),
    );
  }

  void _navigateToRepairs(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RepairsScreen()),
    );
  }

  void _showAnnouncementDialog(BuildContext context) {
    final TextEditingController messageController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Send Announcement'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Send a message to all your tenants:'),
              const SizedBox(height: 16),
              TextField(
                controller: messageController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Enter your announcement message...',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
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
                final message = messageController.text.trim();
                if (message.isNotEmpty) {
                  Navigator.of(context).pop();
                  _showAnnouncementSuccess(context, message);
                }
              },
              child: const Text('Send'),
            ),
          ],
        );
      },
    );
  }

  void _showAnnouncementSuccess(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Announcement sent: $message'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // ========== ACTIVITY DETAILS ==========

  void _showPaymentDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Payment Details'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDetailItem('Tenant:', 'John Mokoena'),
                _buildDetailItem('Room:', 'A12'),
                _buildDetailItem('Amount:', 'R3,500'),
                _buildDetailItem('Date:', 'October 15, 2024'),
                _buildDetailItem('Payment Method:', 'Bank Transfer'),
                _buildDetailItem('Status:', 'Completed', isSuccess: true),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _showReceipt(context);
              },
              child: const Text('View Receipt'),
            ),
          ],
        );
      },
    );
  }

  void _showRepairDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Repair Request Details'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDetailItem('Issue:', 'Leaking tap'),
                _buildDetailItem('Location:', 'Room C07'),
                _buildDetailItem('Reported by:', 'Sarah Johnson'),
                _buildDetailItem('Date Reported:', 'October 15, 2024'),
                _buildDetailItem('Priority:', 'Medium'),
                _buildDetailItem('Status:', 'Pending Review', isWarning: true),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _updateRepairStatus(context);
              },
              child: const Text('Update Status'),
            ),
          ],
        );
      },
    );
  }

  void _showTenantDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Tenant Details'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDetailItem('Name:', 'Lerato Dlamini'),
                _buildDetailItem('Room:', 'B05'),
                _buildDetailItem('Move-in Date:', 'October 14, 2024'),
                _buildDetailItem('Rent:', 'R3,800/month'),
                _buildDetailItem('Contact:', 'lerato.d@email.com'),
                _buildDetailItem('Status:', 'Active', isSuccess: true),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _contactTenant(context);
              },
              child: const Text('Contact'),
            ),
          ],
        );
      },
    );
  }

  void _showLatePaymentDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Late Payment Details'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDetailItem('Tenant:', 'Thabo Nkosi'),
                _buildDetailItem('Room:', 'D08'),
                _buildDetailItem('Amount Due:', 'R3,200'),
                _buildDetailItem('Due Date:', 'October 5, 2024'),
                _buildDetailItem('Days Late:', '10 days'),
                _buildDetailItem('Status:', 'Overdue', isError: true),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _sendReminder(context);
              },
              child: const Text('Send Reminder'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDetailItem(String label, String value, {bool isSuccess = false, bool isWarning = false, bool isError = false}) {
    Color textColor = const Color(0xFF333333);
    if (isSuccess) textColor = Colors.green;
    if (isWarning) textColor = Colors.orange;
    if (isError) textColor = Colors.red;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFF666666),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ========== VIEW ALL ACTIVITY ==========

  void _showAllActivity(BuildContext context) {
    final List<Map<String, dynamic>> allActivities = [
      {
        'icon': Icons.payment,
        'title': 'Rent Received - John Mokoena',
        'time': '2 hours ago',
        'amount': 'R3,500',
        'color': Colors.green,
      },
      {
        'icon': Icons.build,
        'title': 'Repair Request - Room C07',
        'time': '5 hours ago',
        'amount': 'Pending',
        'color': Colors.orange,
      },
      {
        'icon': Icons.person,
        'title': 'New Tenant - Lerato Dlamini',
        'time': 'Yesterday',
        'amount': 'Active',
        'color': Colors.blue,
      },
      {
        'icon': Icons.warning,
        'title': 'Late Payment - Thabo Nkosi',
        'time': '2 days ago',
        'amount': 'R3,200',
        'color': Colors.red,
      },
      {
        'icon': Icons.cleaning_services,
        'title': 'Cleaning Completed - Common Area',
        'time': '3 days ago',
        'amount': 'Done',
        'color': Colors.green,
      },
      {
        'icon': Icons.checklist,
        'title': 'Property Inspection - Student Haven 1',
        'time': '1 week ago',
        'amount': 'Completed',
        'color': Colors.blue,
      },
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.8,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Text(
                'All Activity',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: allActivities.length,
                  itemBuilder: (context, index) {
                    final activity = allActivities[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: Icon(activity['icon'], color: activity['color']),
                        title: Text(activity['title']),
                        subtitle: Text(activity['time']),
                        trailing: Text(
                          activity['amount'],
                          style: TextStyle(
                            color: activity['color'],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        onTap: () {
                          Navigator.pop(context);
                          _showActivityDetails(context, activity['title']);
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ========== HELPER METHODS ==========

  void _showActivityDetails(BuildContext context, String title) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text('Detailed information about "$title" would be shown here in the full implementation.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void _showReceipt(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Payment Receipt'),
          content: const SingleChildScrollView(
            child: Column(
              children: [
                Text('Receipt details would be displayed here.'),
                SizedBox(height: 16),
                Text('This feature will be implemented with proper receipt generation.'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
            TextButton(
              onPressed: () {
                // Implement print/share functionality
              },
              child: const Text('Print'),
            ),
          ],
        );
      },
    );
  }

  void _updateRepairStatus(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Update Repair Status'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Select new status for this repair:'),
              // Would have dropdown with status options
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Repair status updated')),
                );
              },
              child: const Text('Update'),
            ),
          ],
        );
      },
    );
  }

  void _contactTenant(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Contact Tenant'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Choose contact method:'),
              // Would have buttons for call, email, SMS
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening email...')),
                );
              },
              child: const Text('Email'),
            ),
          ],
        );
      },
    );
  }

  void _sendReminder(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Send Payment Reminder'),
          content: const Text('Send a payment reminder to Thabo Nkosi?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Payment reminder sent to tenant'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text('Send Reminder'),
            ),
          ],
        );
      },
    );
  }

  void _showNotification(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('No new notifications'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showProfile(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Profile'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Edwin Ngwenya', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Property Manager'),
              const Text('edwin@smartstay.com'),
              const SizedBox(height: 16),
              _buildProfileStats(),
            ],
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

  Widget _buildProfileStats() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F7FA),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Account Stats',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFF333333),
            ),
          ),
          SizedBox(height: 8),
          Text('• 5 Properties Managed'),
          Text('• 30 Active Tenants'),
          Text('• Member since 2023'),
        ],
      ),
    );
  }
}