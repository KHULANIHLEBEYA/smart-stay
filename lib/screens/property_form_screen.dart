import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/property.dart';
import '../providers/property_provider.dart';

class PropertyFormScreen extends StatefulWidget {
  final Property? existingProperty;

  const PropertyFormScreen({super.key, this.existingProperty});

  @override
  State<PropertyFormScreen> createState() => _PropertyFormScreenState();
}

class _PropertyFormScreenState extends State<PropertyFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final List<String> _selectedUtilities = [];
  final List<String> _selectedFeatures = [];
  bool _isLoading = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _monthlyRentController = TextEditingController();
  final TextEditingController _totalRoomsController = TextEditingController();
  final TextEditingController _purchasePriceController = TextEditingController();
  final TextEditingController _currentValueController = TextEditingController();

  // Available options for utilities and features
  final List<String> _utilitiesOptions = [
    'Water',
    'Electricity',
    'Internet',
    'Cleaning',
    'Gardening',
    'Security',
  ];

  final List<String> _featuresOptions = [
    'Parking',
    'Swimming Pool',
    'Gym',
    'Garden',
    'Security',
    'Elevator',
    'Balcony',
    'Furnished',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.existingProperty != null) {
      _prefillForm();
    }
  }

  void _prefillForm() {
    final property = widget.existingProperty!;
    _nameController.text = property.name;
    _addressController.text = property.address;
    _descriptionController.text = property.description;
    _monthlyRentController.text = property.monthlyRent.toString();
    _totalRoomsController.text = property.totalRooms.toString();
    _purchasePriceController.text = property.purchasePrice.toString();
    _currentValueController.text = property.currentValue.toString();
    _selectedUtilities.addAll(property.utilities);
    _selectedFeatures.addAll(property.features);
  }

  Future<void> _saveProperty() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final property = Property(
        id: widget.existingProperty?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        address: _addressController.text,
        description: _descriptionController.text,
        monthlyRent: double.parse(_monthlyRentController.text),
        totalRooms: int.parse(_totalRoomsController.text),
        occupiedRooms: widget.existingProperty?.occupiedRooms ?? 0,
        purchasePrice: double.parse(_purchasePriceController.text),
        currentValue: double.parse(_currentValueController.text),
        utilities: _selectedUtilities,
        features: _selectedFeatures,
        imageUrl: widget.existingProperty?.imageUrl,
        createdAt: widget.existingProperty?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
      );

      final propertyProvider = Provider.of<PropertyProvider>(context, listen: false);
      
      if (widget.existingProperty == null) {
        // Add new property
        await propertyProvider.addProperty(property);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Property added successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        // Update existing property
        await propertyProvider.updateProperty(property);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Property updated successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error saving property: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _deleteProperty() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Property'),
        content: const Text('Are you sure you want to delete this property? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() => _isLoading = true);
      try {
        final propertyProvider = Provider.of<PropertyProvider>(context, listen: false);
        await propertyProvider.deleteProperty(widget.existingProperty!.id);
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Property deleted successfully'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error deleting property: $e'),
            backgroundColor: Colors.red,
          ),
        );
      } finally {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingProperty == null ? 'Add Property' : 'Edit Property'),
        actions: [
          if (widget.existingProperty != null)
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: _deleteProperty,
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    // Basic Information Section
                    _buildSectionHeader('Basic Information'),
                    const SizedBox(height: 16),
                    
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Property Name *',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.apartment),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter property name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    
                    TextFormField(
                      controller: _addressController,
                      decoration: const InputDecoration(
                        labelText: 'Address *',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.location_on),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter address';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    
                    TextFormField(
                      controller: _descriptionController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Description',
                        border: OutlineInputBorder(),
                        alignLabelWithHint: true,
                      ),
                    ),
                    
                    // Financial Information Section
                    _buildSectionHeader('Financial Information'),
                    const SizedBox(height: 16),
                    
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _monthlyRentController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Monthly Rent *',
                              border: OutlineInputBorder(),
                              prefixText: 'R ',
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter monthly rent';
                              }
                              if (double.tryParse(value) == null) {
                                return 'Please enter a valid number';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: TextFormField(
                            controller: _totalRoomsController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Total Rooms *',
                              border: OutlineInputBorder(),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter total rooms';
                              }
                              if (int.tryParse(value) == null) {
                                return 'Please enter a valid number';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _purchasePriceController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Purchase Price',
                              border: OutlineInputBorder(),
                              prefixText: 'R ',
                            ),
                            validator: (value) {
                              if (value != null && value.isNotEmpty && double.tryParse(value) == null) {
                                return 'Please enter a valid number';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: TextFormField(
                            controller: _currentValueController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Current Value',
                              border: OutlineInputBorder(),
                              prefixText: 'R ',
                            ),
                            validator: (value) {
                              if (value != null && value.isNotEmpty && double.tryParse(value) == null) {
                                return 'Please enter a valid number';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    
                    // Utilities Section
                    _buildSectionHeader('Utilities Included'),
                    const SizedBox(height: 16),
                    _buildMultiSelectChips(_utilitiesOptions, _selectedUtilities, 'utilities'),
                    
                    // Features Section
                    _buildSectionHeader('Property Features'),
                    const SizedBox(height: 16),
                    _buildMultiSelectChips(_featuresOptions, _selectedFeatures, 'features'),
                    
                    // Save Button
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: _saveProperty,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E86AB),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        widget.existingProperty == null ? 'Add Property' : 'Update Property',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color(0xFF333333),
      ),
    );
  }

  Widget _buildMultiSelectChips(List<String> options, List<String> selected, String type) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.map((option) {
        final isSelected = selected.contains(option);
        return FilterChip(
          label: Text(option),
          selected: isSelected,
          onSelected: (selected) {
            setState(() {
              if (selected) {
                if (type == 'utilities') {
                  _selectedUtilities.add(option);
                } else {
                  _selectedFeatures.add(option);
                }
              } else {
                if (type == 'utilities') {
                  _selectedUtilities.remove(option);
                } else {
                  _selectedFeatures.remove(option);
                }
              }
            });
          },
          backgroundColor: Colors.white,
          selectedColor: const Color(0xFF2E86AB).withOpacity(0.2),
          checkmarkColor: const Color(0xFF2E86AB),
          labelStyle: TextStyle(
            color: isSelected ? const Color(0xFF2E86AB) : const Color(0xFF666666),
          ),
          side: BorderSide(
            color: isSelected ? const Color(0xFF2E86AB) : Colors.grey.shade300,
          ),
        );
      }).toList(),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _descriptionController.dispose();
    _monthlyRentController.dispose();
    _totalRoomsController.dispose();
    _purchasePriceController.dispose();
    _currentValueController.dispose();
    super.dispose();
  }
}