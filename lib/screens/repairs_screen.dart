import 'package:flutter/material.dart';
import '../models/repair_request.dart';
import '../services/repair_service.dart';
import '../helpers/repair_helper.dart';
import '../widgets/repair_card.dart';

class RepairsScreen extends StatefulWidget {
  const RepairsScreen({super.key});

  @override
  State<RepairsScreen> createState() => _RepairsScreenState();
}

class _RepairsScreenState extends State<RepairsScreen> with SingleTickerProviderStateMixin {
  final List<RepairRequest> _allRepairs = RepairService.getSampleRepairRequests();
  late List<RepairRequest> _filteredRepairs;
  final TextEditingController _searchController = TextEditingController();
  
  late TabController _tabController;
  final List<String> _tabLabels = ['All', 'Pending', 'In Progress', 'Completed'];
  int _currentTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabLabels.length, vsync: this);
    _tabController.addListener(_handleTabSelection);
    _filteredRepairs = _allRepairs;
  }

  void _handleTabSelection() {
    if (_tabController.indexIsChanging) {
      setState(() {
        _currentTabIndex = _tabController.index;
        _filterRepairsByTab();
      });
    }
  }

  void _filterRepairsByTab() {
    setState(() {
      switch (_currentTabIndex) {
        case 0: // All
          _filteredRepairs = _allRepairs;
          break;
        case 1: // Pending
          _filteredRepairs = _allRepairs.where((repair) => repair.status == 'Pending').toList();
          break;
        case 2: // In Progress
          _filteredRepairs = _allRepairs.where((repair) => repair.status == 'In Progress').toList();
          break;
        case 3: // Completed
          _filteredRepairs = _allRepairs.where((repair) => repair.status == 'Completed').toList();
          break;
      }
      
      // Apply search filter if any
      if (_searchController.text.isNotEmpty) {
        _searchRepairs(_searchController.text);
      }
    });
  }

  void _searchRepairs(String query) {
    setState(() {
      if (query.isEmpty) {
        _filterRepairsByTab();
      } else {
        _filteredRepairs = _filteredRepairs.where((repair) {
          return repair.issue.toLowerCase().contains(query.toLowerCase()) ||
                 repair.tenantName.toLowerCase().contains(query.toLowerCase()) ||
                 repair.room.toLowerCase().contains(query.toLowerCase()) ||
                 repair.description.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  Map<String, int> get _repairStats {
    return RepairService.getRepairStats(_allRepairs);
  }

  void _showNewRepairForm() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => _buildRepairForm(),
    );
  }

  void _showAssignTechnicianDialog(RepairRequest repair) {
    final technicians = RepairService.getTechnicians();
    String? selectedTechnician = repair.assignedTechnician;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Assign Technician'),
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Select a technician for this repair:'),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: selectedTechnician,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedTechnician = newValue;
                        });
                      },
                      items: technicians.map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      decoration: const InputDecoration(
                        labelText: 'Technician',
                        border: OutlineInputBorder(),
                      ),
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
                  onPressed: selectedTechnician != null
                      ? () {
                          _assignTechnician(repair, selectedTechnician!);
                          Navigator.of(context).pop();
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E86AB),
                  ),
                  child: const Text('Assign'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showCompleteRepairDialog(RepairRequest repair) {
    final TextEditingController notesController = TextEditingController(
      text: repair.technicianNotes ?? ''
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Complete Repair'),
          content: SizedBox(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Add completion notes:'),
                const SizedBox(height: 16),
                TextField(
                  controller: notesController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Completion Notes',
                    border: OutlineInputBorder(),
                    hintText: 'Describe what was done to fix the issue...',
                  ),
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
                _completeRepair(repair, notesController.text);
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4CAF50),
              ),
              child: const Text('Mark Complete'),
            ),
          ],
        );
      },
    );
  }

  void _assignTechnician(RepairRequest repair, String technician) {
    setState(() {
      final index = _allRepairs.indexWhere((r) => r.id == repair.id);
      if (index != -1) {
        _allRepairs[index] = RepairRequest(
          id: repair.id,
          tenantId: repair.tenantId,
          tenantName: repair.tenantName,
          room: repair.room,
          property: repair.property,
          issue: repair.issue,
          description: repair.description,
          status: 'In Progress',
          submittedDate: repair.submittedDate,
          assignedTechnician: technician,
          priority: repair.priority,
        );
        _filterRepairsByTab();
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Assigned $technician to ${repair.issue}'),
            backgroundColor: const Color(0xFF4CAF50),
          ),
        );
      }
    });
  }

  void _completeRepair(RepairRequest repair, String notes) {
    setState(() {
      final index = _allRepairs.indexWhere((r) => r.id == repair.id);
      if (index != -1) {
        _allRepairs[index] = RepairRequest(
          id: repair.id,
          tenantId: repair.tenantId,
          tenantName: repair.tenantName,
          room: repair.room,
          property: repair.property,
          issue: repair.issue,
          description: repair.description,
          status: 'Completed',
          submittedDate: repair.submittedDate,
          completedDate: DateTime.now(),
          assignedTechnician: repair.assignedTechnician,
          technicianNotes: notes.isNotEmpty ? notes : null,
          priority: repair.priority,
        );
        _filterRepairsByTab();
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Completed repair: ${repair.issue}'),
            backgroundColor: const Color(0xFF4CAF50),
          ),
        );
      }
    });
  }

  void _submitNewRepair(Map<String, dynamic> formData) {
    final newRepair = RepairRequest(
      id: '${_allRepairs.length + 1}',
      tenantId: '0', // Default for new requests
      tenantName: 'System', // Could be current user
      room: formData['room']!,
      property: 'Student Haven 1', // Default property
      issue: formData['issue']!,
      description: formData['description']!,
      status: 'Pending',
      submittedDate: DateTime.now(),
      priority: formData['priority']!,
    );

    setState(() {
      _allRepairs.insert(0, newRepair);
      _filterRepairsByTab();
    });

    Navigator.of(context).pop();
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Repair request submitted successfully!'),
        backgroundColor: Color(0xFF4CAF50),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Repairs & Maintenance'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF333333),
        elevation: 1,
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF2E86AB),
          unselectedLabelColor: const Color(0xFF666666),
          indicatorColor: const Color(0xFF2E86AB),
          tabs: _tabLabels.map((label) => Tab(text: label)).toList(),
        ),
      ),
      body: Column(
        children: [
          // Stats Overview
          _buildStatsOverview(),
          
          // Search Bar
          _buildSearchBar(),
          
          // Results Count
          _buildResultsCount(),
          
          // Repairs List
          Expanded(
            child: _filteredRepairs.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredRepairs.length,
                    itemBuilder: (context, index) {
                      final repair = _filteredRepairs[index];
                      return RepairCard(
                        repair: repair,
                        onTap: () {
                          _showRepairDetails(repair);
                        },
                        onAssign: repair.status == 'Pending' ? () {
                          _showAssignTechnicianDialog(repair);
                        } : null,
                        onComplete: repair.status == 'In Progress' ? () {
                          _showCompleteRepairDialog(repair);
                        } : null,
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showNewRepairForm,
        backgroundColor: const Color(0xFF2E86AB),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildStatsOverview() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('Total', _repairStats['total']!.toString(), const Color(0xFF2E86AB)),
          _buildStatItem('Pending', _repairStats['pending']!.toString(), const Color(0xFFFF9800)),
          _buildStatItem('In Progress', _repairStats['inProgress']!.toString(), const Color(0xFF2196F3)),
          _buildStatItem('Completed', _repairStats['completed']!.toString(), const Color(0xFF4CAF50)),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF666666),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Padding(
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
          onChanged: _searchRepairs,
          decoration: const InputDecoration(
            hintText: 'Search by issue, tenant, or room...',
            prefixIcon: Icon(Icons.search, color: Color(0xFF666666)),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultsCount() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '${_filteredRepairs.length} repairs found',
            style: const TextStyle(
              color: Color(0xFF666666),
              fontSize: 14,
            ),
          ),
          Text(
            '${_repairStats['overdue']} overdue',
            style: const TextStyle(
              color: Color(0xFFF44336),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.build_outlined,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          const Text(
            'No repairs found',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF666666),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _currentTabIndex == 0 
                ? 'Tap + to add your first repair request'
                : 'No ${_tabLabels[_currentTabIndex].toLowerCase()} repairs',
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF999999),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRepairForm() {
    final formKey = GlobalKey<FormState>();
    final Map<String, dynamic> formData = {
      'room': RepairService.getRoomOptions().first,
      'issue': '',
      'description': '',
      'priority': 'Medium',
    };

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'New Repair Request',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 16),
            
            // Room Selection
            DropdownButtonFormField<String>(
              initialValue: formData['room'],
              onChanged: (String? newValue) {
                formData['room'] = newValue;
              },
              items: RepairService.getRoomOptions().map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text('Room $value'),
                );
              }).toList(),
              decoration: const InputDecoration(
                labelText: 'Room',
                border: OutlineInputBorder(),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Issue Title
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Issue Title',
                border: OutlineInputBorder(),
                hintText: 'e.g., Leaking tap, Broken window',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter an issue title';
                }
                return null;
              },
              onSaved: (value) {
                formData['issue'] = value;
              },
            ),
            
            const SizedBox(height: 16),
            
            // Priority Selection
            DropdownButtonFormField<String>(
              initialValue: formData['priority'],
              onChanged: (String? newValue) {
                formData['priority'] = newValue;
              },
              items: RepairService.getPriorityOptions().map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              decoration: const InputDecoration(
                labelText: 'Priority',
                border: OutlineInputBorder(),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Description
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
                hintText: 'Describe the issue in detail...',
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a description';
                }
                return null;
              },
              onSaved: (value) {
                formData['description'] = value;
              },
            ),
            
            const SizedBox(height: 24),
            
            // Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    formKey.currentState!.save();
                    _submitNewRepair(formData);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E86AB),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Submit Repair Request'),
              ),
            ),
            
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _showRepairDetails(RepairRequest repair) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(repair.issue),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children: [
                _buildDetailItem('Room', '${repair.room} • ${repair.property}'),
                _buildDetailItem('Submitted By', repair.tenantName),
                _buildDetailItem('Submitted Date', RepairHelper.formatDate(repair.submittedDate)),
                _buildDetailItem('Status', repair.status),
                _buildDetailItem('Priority', repair.priority),
                _buildDetailItem('Description', repair.description),
                if (repair.assignedTechnician != null)
                  _buildDetailItem('Assigned Technician', repair.assignedTechnician!),
                if (repair.technicianNotes != null)
                  _buildDetailItem('Technician Notes', repair.technicianNotes!),
                if (repair.completedDate != null)
                  _buildDetailItem('Completed Date', RepairHelper.formatDate(repair.completedDate!)),
                if (repair.isOverdue)
                  _buildDetailItem('Status', 'OVERDUE - ${repair.daysOpen} days open'),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF666666),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }
}