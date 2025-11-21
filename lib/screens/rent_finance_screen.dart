import 'package:flutter/material.dart';
import '../models/rent_payment.dart';
import '../services/rent_service.dart';
import '../helpers/rent_helper.dart';
import '../widgets/rent_card.dart';

class RentFinanceScreen extends StatefulWidget {
  const RentFinanceScreen({super.key});

  @override
  State<RentFinanceScreen> createState() => _RentFinanceScreenState();
}

class _RentFinanceScreenState extends State<RentFinanceScreen> {
  final List<RentPayment> _allPayments = RentService.getSampleRentData();
  late List<RentPayment> _filteredPayments;
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';
  String _selectedMonth = 'October 2024';

  @override
  void initState() {
    super.initState();
    _filteredPayments = _allPayments;
  }

  void _searchPayments(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredPayments = _allPayments;
      } else {
        _filteredPayments = _allPayments.where((payment) {
          return payment.tenantName.toLowerCase().contains(query.toLowerCase()) ||
                 payment.room.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
      _applyStatusFilter(_selectedFilter);
    });
  }

  void _applyStatusFilter(String status) {
    setState(() {
      _selectedFilter = status;
      if (status == 'All') {
        if (_searchController.text.isEmpty) {
          _filteredPayments = _allPayments;
        }
      } else {
        _filteredPayments = _filteredPayments.where((payment) {
          return payment.status.toLowerCase() == status.toLowerCase();
        }).toList();
      }
    });
  }

  Map<String, dynamic> get _financialSummary {
    return RentService.getFinancialSummary(_allPayments);
  }

  void _showGenerateInvoiceDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Generate Invoice'),
          content: const Text('Invoice generation feature will be implemented in the next update.'),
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

  void _showExportReportDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Export Report'),
          content: const Text('PDF export functionality will be implemented in the next update.'),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rent & Finance'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF333333),
        elevation: 1,
      ),
      body: Column(
        children: [
          // Fixed Header Section (won't scroll)
          _buildHeaderSection(),
          
          // Scrollable Content Section
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Financial Summary Cards
                  _buildSummaryCards(),
                  
                  const SizedBox(height: 16),
                  
                  // Action Buttons
                  _buildActionButtons(),
                  
                  const SizedBox(height: 16),
                  
                  // Search and Filters
                  _buildSearchAndFilters(),
                  
                  const SizedBox(height: 8),
                  
                  // Results Count
                  _buildResultsCount(),
                  
                  const SizedBox(height: 8),
                  
                  // Rent Payments List
                  _buildPaymentsList(),
                  
                  const SizedBox(height: 16), // Extra padding at bottom
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Current Period:',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF333333),
                  ),
                ),
                DropdownButton<String>(
                  value: _selectedMonth,
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedMonth = newValue!;
                    });
                  },
                  items: <String>[
                    'September 2024',
                    'October 2024',
                    'November 2024',
                    'December 2024'
                  ].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.4,
        children: [
          _buildSummaryCard(
            title: 'Total Due',
            value: RentHelper.formatCurrency(_financialSummary['totalDue']),
            color: const Color(0xFF2E86AB),
            icon: Icons.attach_money,
          ),
          _buildSummaryCard(
            title: 'Collected',
            value: RentHelper.formatCurrency(_financialSummary['collected']),
            color: const Color(0xFF4CAF50),
            icon: Icons.check_circle,
          ),
          _buildSummaryCard(
            title: 'Outstanding',
            value: RentHelper.formatCurrency(_financialSummary['outstanding']),
            color: const Color(0xFFFF9800),
            icon: Icons.pending,
          ),
          _buildSummaryCard(
            title: 'Collection Rate',
            value: '${_financialSummary['collectionRate'].toStringAsFixed(1)}%',
            color: const Color(0xFF9C27B0),
            icon: Icons.trending_up,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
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
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(icon, color: color, size: 18),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF333333),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: _showGenerateInvoiceDialog,
              icon: const Icon(Icons.receipt, size: 18),
              label: const Text('Generate Invoice'),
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
              onPressed: _showExportReportDialog,
              icon: const Icon(Icons.picture_as_pdf, size: 18),
              label: const Text('Export PDF'),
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
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    return Column(
      children: [
        // Search Bar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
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
            child: TextField(
              controller: _searchController,
              onChanged: _searchPayments,
              decoration: const InputDecoration(
                hintText: 'Search by tenant or room...',
                prefixIcon: Icon(Icons.search, color: Color(0xFF666666)),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        // Filter Chips
        SizedBox(
          height: 50,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _buildFilterChip('All'),
              _buildFilterChip('Paid'),
              _buildFilterChip('Late'),
              _buildFilterChip('Due'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildResultsCount() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '${_filteredPayments.length} payments found',
            style: const TextStyle(
              color: Color(0xFF666666),
              fontSize: 14,
            ),
          ),
          Text(
            'Total: ${_allPayments.length} payments',
            style: const TextStyle(
              color: Color(0xFF2E86AB),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentsList() {
    if (_filteredPayments.isEmpty) {
      return const SizedBox(
        height: 200,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.attach_money_outlined,
                size: 64,
                color: Color(0xFFCCCCCC),
              ),
              SizedBox(height: 16),
              Text(
                'No payments found',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF666666),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _filteredPayments.length,
      itemBuilder: (context, index) {
        final payment = _filteredPayments[index];
        return RentCard(
          payment: payment,
          onTap: () {
            _showPaymentDetails(context, payment);
          },
        );
      },
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilter == label;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          _applyStatusFilter(selected ? label : 'All');
        },
        backgroundColor: Colors.white,
        selectedColor: const Color(0xFF2E86AB),
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : const Color(0xFF666666),
        ),
        side: BorderSide(
          color: isSelected ? const Color(0xFF2E86AB) : const Color(0xFFDDDDDD),
        ),
      ),
    );
  }

  void _showPaymentDetails(BuildContext context, RentPayment payment) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Payment Details - ${payment.tenantName}'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children: [
                _buildDetailItem('Room', payment.room),
                _buildDetailItem('Amount', RentHelper.formatCurrency(payment.amount)),
                _buildDetailItem('Due Date', RentHelper.formatDate(payment.dueDate)),
                _buildDetailItem('Status', payment.status),
                if (payment.paidDate != null)
                  _buildDetailItem('Paid Date', RentHelper.formatDate(payment.paidDate!)),
                if (payment.paymentMethod != null)
                  _buildDetailItem('Payment Method', payment.paymentMethod!),
                if (payment.isOverdue)
                  _buildDetailItem('Days Overdue', '${payment.daysLate} days'),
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

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$label:',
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
}