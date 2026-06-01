import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/contact_entity.dart';
import '../../domain/repositories/contact_repository.dart';
import '../models/contact_model.dart';

class ContactRepositoryImpl implements ContactRepository {
  final FirebaseFirestore firestore;

  ContactRepositoryImpl({required this.firestore});

  @override
  Stream<List<ContactEntity>> getContacts(String userId) {
    return firestore
        .collection('emergency_contacts')
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => ContactModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  @override
  Future<void> addContact(ContactEntity contact) async {
    final docRef = firestore.collection('emergency_contacts').doc();
    final model = ContactModel(
      contactId: docRef.id,
      userId: contact.userId,
      name: contact.name,
      phone: contact.phone,
      relationship: contact.relationship,
    );
    
    // Check limit of 5 contacts
    final snapshot = await firestore
        .collection('emergency_contacts')
        .where('userId', isEqualTo: contact.userId)
        .get();
        
    if (snapshot.docs.length >= 5) {
      throw Exception('Maximum 5 emergency contacts allowed.');
    }

    await docRef.set(model.toMap());
  }

  @override
  Future<void> updateContact(ContactEntity contact) async {
    final model = ContactModel.fromEntity(contact);
    await firestore
        .collection('emergency_contacts')
        .doc(contact.contactId)
        .update(model.toMap());
  }

  @override
  Future<void> deleteContact(String contactId) async {
    await firestore.collection('emergency_contacts').doc(contactId).delete();
  }
}
