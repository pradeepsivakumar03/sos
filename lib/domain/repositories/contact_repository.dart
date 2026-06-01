import '../entities/contact_entity.dart';

abstract class ContactRepository {
  Stream<List<ContactEntity>> getContacts(String userId);
  Future<void> addContact(ContactEntity contact);
  Future<void> updateContact(ContactEntity contact);
  Future<void> deleteContact(String contactId);
}
