import 'package:equatable/equatable.dart';
import '../../../domain/entities/contact_entity.dart';

abstract class ContactEvent extends Equatable {
  const ContactEvent();

  @override
  List<Object> get props => [];
}

class LoadContacts extends ContactEvent {
  final String userId;

  const LoadContacts(this.userId);

  @override
  List<Object> get props => [userId];
}

class AddContact extends ContactEvent {
  final ContactEntity contact;

  const AddContact(this.contact);

  @override
  List<Object> get props => [contact];
}

class UpdateContact extends ContactEvent {
  final ContactEntity contact;

  const UpdateContact(this.contact);

  @override
  List<Object> get props => [contact];
}

class DeleteContact extends ContactEvent {
  final String contactId;

  const DeleteContact(this.contactId);

  @override
  List<Object> get props => [contactId];
}
