import 'package:cloud_firestore/cloud_firestore.dart';

class ServiceItem {
  final String id;
  final String title;
  final String description;
  final String iconKey;
  final String userId;

  ServiceItem({
    required this.id,
    required this.title,
    required this.description,
    required this.iconKey,
    required this.userId,
  });

  factory ServiceItem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ServiceItem(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      iconKey: data['iconKey'] ?? 'repair',
      userId: data['userId'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'iconKey': iconKey,
      'userId': userId,
    };
  }
}