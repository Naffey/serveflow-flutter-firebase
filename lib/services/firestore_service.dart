import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/service_item.dart';

class FirestoreService {
  final CollectionReference _servicesRef =
      FirebaseFirestore.instance.collection('services');

  String get _uid => FirebaseAuth.instance.currentUser?.uid ?? '';

  // CREATE
  Future<void> addService({
    required String title,
    required String description,
    required String iconKey,
  }) async {
    await _servicesRef.add({
      'title': title.trim(),
      'description': description.trim(),
      'iconKey': iconKey,
      'userId': _uid,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // READ (Real-time stream)
  Stream<List<ServiceItem>> streamUserServices() {
    return _servicesRef
        .where('userId', isEqualTo: _uid)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => ServiceItem.fromFirestore(doc))
          .toList();
    });
  }

  // UPDATE
  Future<void> updateService({
    required String id,
    required String title,
    required String description,
    required String iconKey,
  }) async {
    await _servicesRef.doc(id).update({
      'title': title.trim(),
      'description': description.trim(),
      'iconKey': iconKey,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // DELETE
  Future<void> deleteService(String id) async {
    await _servicesRef.doc(id).delete();
  }
}