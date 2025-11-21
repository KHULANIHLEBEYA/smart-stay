import 'package:flutter/foundation.dart';
import '../models/tenant.dart';
import '../services/firebase_service.dart';

class TenantProvider with ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  List<Tenant> _tenants = [];
  final bool _isLoading = false;

  List<Tenant> get tenants => _tenants;
  bool get isLoading => _isLoading;

  void initialize(String userId) {
    // Initialize tenant data
    _loadTenants();
  }

  void clear() {
    _tenants = [];
    notifyListeners();
  }

  void _loadTenants() {
    // Implement tenant loading logic
  }

  // Add other tenant management methods...
}