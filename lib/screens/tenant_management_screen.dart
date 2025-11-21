import 'package:flutter/material.dart';
import '../models/tenant.dart';
import '../services/tenant_service.dart';
import '../widgets/tenant_card.dart';
import 'tenant_profile_screen.dart';

class TenantManagementScreen extends StatefulWidget {
  const TenantManagementScreen({super.key});

  @override
  State<TenantManagementScreen> createState() => _TenantManagementScreenState();
}

class _TenantManagementScreenState extends State<TenantManagementScreen> {
  final List<Tenant> _allTenants = TenantService.getSampleTenants();
  late List<Tenant> _filteredTenants;
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _filteredTenants = _allTenants;
  }

  void _searchTenants(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredTenants = _allTenants;
      } else {
        _filteredTenants = TenantService.searchTenants(_allTenants, query);
      }
      _applyStatusFilter(_selectedFilter);
    });
  }

  void _applyStatusFilter(String status) {
    setState(() {
      _selectedFilter = status;
      if (status == 'All') {
        // Don't filter if search is active
        if (_searchController.text.isEmpty) {
          _filteredTenants = _allTenants;
        }
      } else {
        _filteredTenants = _filteredTenants.where((tenant) {
          return tenant.status.toLowerCase() == status.toLowerCase();
        }).toList();
      }
    });
  }

  void _showAddTenantDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Add New Tenant'),
          content: const Text(
              'Add tenant functionality will be implemented in the next update.'),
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
        title: const Text('Tenant Management'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF333333),
        elevation: 1,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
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
              child: TextField(
                controller: _searchController,
                onChanged: _searchTenants,
                decoration: const InputDecoration(
                  hintText: 'Search by name, room, or property...',
                  prefixIcon:
                      Icon(Icons.search, color: Color(0xFF666666)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ),

          // Filter Chips
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildFilterChip('All'),
                _buildFilterChip('Active'),
                _buildFilterChip('Late'),
                _buildFilterChip('Vacant'),
              ],
            ),
          ),

          // Results Count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_filteredTenants.length} tenants found',
                  style: const TextStyle(
                    color: Color(0xFF666666),
                    fontSize: 14,
                  ),
                ),
                Text(
                  'Total: ${_allTenants.length} tenants',
                  style: const TextStyle(
                    color: Color(0xFF2E86AB),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // Tenant List
          Expanded(
            child: _filteredTenants.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.people_outline,
                          size: 64,
                          color: Color(0xFFCCCCCC),
                        ),
                        SizedBox(height: 16),
                        Text(
                          'No tenants found',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF666666),
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _filteredTenants.length,
                    itemBuilder: (context, index) {
                      final tenant = _filteredTenants[index];
                      return TenantCard(
                        tenant: tenant,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  TenantProfileScreen(tenant: tenant),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTenantDialog,
        backgroundColor: const Color(0xFF2E86AB),
        child: const Icon(Icons.person_add, color: Colors.white),
      ),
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
}
