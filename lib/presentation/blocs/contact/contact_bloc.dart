import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sos/domain/entities/contact_entity.dart';
import '../../../domain/repositories/contact_repository.dart';
import 'contact_event.dart';
import 'contact_state.dart';

class ContactBloc extends Bloc<ContactEvent, ContactState> {
  final ContactRepository contactRepository;
  StreamSubscription? _contactSubscription;

  ContactBloc({required this.contactRepository}) : super(ContactInitial()) {
    on<LoadContacts>(_onLoadContacts);
    on<AddContact>(_onAddContact);
    on<UpdateContact>(_onUpdateContact);
    on<DeleteContact>(_onDeleteContact);
    on<_ContactsUpdated>((event, emit) => emit(ContactsLoaded(event.contacts)));
    on<_ContactErrorEvent>((event, emit) => emit(ContactError(event.error)));
  }

  void _onLoadContacts(LoadContacts event, Emitter<ContactState> emit) {
    emit(ContactLoading());
    _contactSubscription?.cancel();
    _contactSubscription = contactRepository.getContacts(event.userId).listen(
      (contacts) {
        add(_ContactsUpdated(contacts));
      },
      onError: (error) {
        add(_ContactErrorEvent(error.toString()));
      },
    );
  }

  void _onAddContact(AddContact event, Emitter<ContactState> emit) async {
    try {
      await contactRepository.addContact(event.contact);
      emit(const ContactOperationSuccess('Contact added successfully'));
    } catch (e) {
      emit(ContactError(e.toString()));
    }
  }

  void _onUpdateContact(UpdateContact event, Emitter<ContactState> emit) async {
    try {
      await contactRepository.updateContact(event.contact);
      emit(const ContactOperationSuccess('Contact updated successfully'));
    } catch (e) {
      emit(ContactError(e.toString()));
    }
  }

  void _onDeleteContact(DeleteContact event, Emitter<ContactState> emit) async {
    try {
      await contactRepository.deleteContact(event.contactId);
      emit(const ContactOperationSuccess('Contact deleted successfully'));
    } catch (e) {
      emit(ContactError(e.toString()));
    }
  }

  // Internal events for stream
  Future<void> close() {
    _contactSubscription?.cancel();
    return super.close();
  }
}

class _ContactsUpdated extends ContactEvent {
  final List<ContactEntity> contacts;
  const _ContactsUpdated(this.contacts);
}

class _ContactErrorEvent extends ContactEvent {
  final String error;
  const _ContactErrorEvent(this.error);
}
