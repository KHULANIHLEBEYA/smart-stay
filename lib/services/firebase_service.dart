import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';
import '../models/property.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  String get currentUserId => _auth.currentUser?.uid ?? '';

  // Properties Collection
  CollectionReference get propertiesCollection => 
      _firestore.collection('users').doc(currentUserId).collection('properties');

  // Properties CRUD Operations
  Future<void> addProperty(Property property) async {
    await propertiesCollection.doc(property.id).set(property.toMap());
  }

  Future<void> updateProperty(Property property) async {
    await propertiesCollection.doc(property.id).update(property.toMap());
  }

  Future<void> deleteProperty(String propertyId) async {
    await propertiesCollection.doc(propertyId).delete();
  }

  Stream<List<Property>> getProperties() {
    return propertiesCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Property.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  // Image Upload
  Future<String> uploadPropertyImage(String propertyId, File image) async {
    final ref = _storage.ref().child('property_images/$propertyId/${DateTime.now().millisecondsSinceEpoch}');
    final uploadTask = await ref.putFile(image);
    return await uploadTask.ref.getDownloadURL();
  }
}