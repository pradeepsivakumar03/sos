import '../../domain/entities/contact_entity.dart';

class ContactModel extends ContactEntity {
  const ContactModel({
    required super.contactId,
    required super.userId,
    required super.name,
    required super.phone,
    required super.relationship,
  });

  factory ContactModel.fromMap(Map<String, dynamic> map, String docId) {
    return ContactModel(
      contactId: docId,
      userId: map['userId'] ?? '',
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      relationship: map['relationship'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'name': name,
      'phone': phone,
      'relationship': relationship,
    };
  }

  factory ContactModel.fromEntity(ContactEntity entity) {
    return ContactModel(
      contactId: entity.contactId,
      userId: entity.userId,
      name: entity.name,
      phone: entity.phone,
      relationship: entity.relationship,
    );
  }
}
