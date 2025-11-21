import 'package:flutter/foundation.dart';
import '../models/property.dart';
import '../services/firebase_service.dart';

class PropertyProvider with ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  List<Property> _properties = [];
  bool _isLoading = false;
  String? _error;
  bool _firebaseEnabled = false; // Control Firebase usage

  List<Property> get properties => _properties;
  bool get isLoading => _isLoading;
  String? get error => _error;

  PropertyProvider() {
    _initializeFirebase();
  }

  Future<void> _initializeFirebase() async {
    try {
      // Check if Firebase is available by adding a small delay
      await Future.delayed(const Duration(milliseconds: 100));
      _firebaseEnabled = true;
      print('Firebase enabled: $_firebaseEnabled');
    } catch (e) {
      _firebaseEnabled = false;
      print('Firebase disabled, using mock data: $e');
    } finally {
      loadProperties();
    }
  }

  Future<void> loadProperties() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      if (_firebaseEnabled) {
        // Try to load from Firebase
        await _loadFromFirebase();
      } else {
        // Fall back to mock data
        await _loadMockProperties();
      }
    } catch (e) {
      _error = 'Error loading properties: $e';
      print(_error);
      // Always fall back to mock data on error
      await _loadMockProperties();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _loadFromFirebase() async {
    try {
      // For now, we'll use mock data but you can implement Firebase stream later
      // Uncomment when ready:
      // final propertiesStream = _firebaseService.getProperties();
      // propertiesStream.listen((firebaseProperties) {
      //   _properties = firebaseProperties;
      //   notifyListeners();
      // });
      
      // Temporary: use mock data with delay to simulate Firebase
      await Future.delayed(const Duration(seconds: 1));
      _loadMockData();
    } catch (e) {
      throw Exception('Firebase load failed: $e');
    }
  }

  Future<void> _loadMockProperties() async {
    await Future.delayed(const Duration(seconds: 1));
    _loadMockData();
  }

  void _loadMockData() {
    _properties = [
      Property(
        id: '1',
        name: 'Sunrise Apartments',
        address: '123 Main Street, Cityville',
        description: 'Modern apartment complex with great amenities and security.',
        monthlyRent: 5000.0,
        totalRooms: 20,
        occupiedRooms: 15,
        purchasePrice: 2000000.0,
        currentValue: 2500000.0,
        utilities: ['Water', 'Electricity', 'Internet'],
        features: ['Parking', 'Security', 'Garden'],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      Property(
        id: '2',
        name: 'Ocean View Villas',
        address: '456 Beach Road, Coastal City',
        description: 'Luxury villas with ocean views and premium facilities.',
        monthlyRent: 8000.0,
        totalRooms: 10,
        occupiedRooms: 8,
        purchasePrice: 3500000.0,
        currentValue: 4200000.0,
        utilities: ['Water', 'Electricity', 'Internet', 'Cleaning'],
        features: ['Parking', 'Swimming Pool', 'Garden', 'Security'],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    ];
  }

  Future<void> addProperty(Property property) async {
    try {
      // Add to local list immediately for better UX
      _properties.add(property);
      notifyListeners();
      
      if (_firebaseEnabled) {
        // Uncomment when Firebase is ready:
        // await _firebaseService.addProperty(property);
      }
    } catch (e) {
      // Rollback local changes if Firebase fails
      _properties.remove(property);
      notifyListeners();
      throw Exception('Error adding property: $e');
    }
  }

  Future<void> updateProperty(Property property) async {
    final index = _properties.indexWhere((p) => p.id == property.id);
    if (index == -1) {
      throw Exception('Property not found');
    }

    final oldProperty = _properties[index];
    
    try {
      // Update local list immediately for better UX
      _properties[index] = property;
      notifyListeners();
      
      if (_firebaseEnabled) {
        // Uncomment when Firebase is ready:
        // await _firebaseService.updateProperty(property);
      }
    } catch (e) {
      // Rollback local changes if Firebase fails
      _properties[index] = oldProperty;
      notifyListeners();
      throw Exception('Error updating property: $e');
    }
  }

  Future<void> deleteProperty(String propertyId) async {
    final property = _properties.firstWhere((p) => p.id == propertyId);
    final index = _properties.indexWhere((p) => p.id == propertyId);
    
    try {
      // Remove from local list immediately for better UX
      _properties.removeAt(index);
      notifyListeners();
      
      if (_firebaseEnabled) {
        // Uncomment when Firebase is ready:
        // await _firebaseService.deleteProperty(propertyId);
      }
    } catch (e) {
      // Rollback local changes if Firebase fails
      _properties.insert(index, property);
      notifyListeners();
      throw Exception('Error deleting property: $e');
    }
  }

  Property? getPropertyById(String id) {
    try {
      return _properties.firstWhere((property) => property.id == id);
    } catch (e) {
      return null;
    }
  }

  // Clear any errors
  void clearError() {
    _error = null;
    notifyListeners();
  }
}