import 'package:equatable/equatable.dart';

class ContactEntity extends Equatable {
  final String contactId;
  final String userId;
  final String name;
  final String phone;
  final String relationship;

  const ContactEntity({
    required this.contactId,
    required this.userId,
    required this.name,
    required this.phone,
    required this.relationship,
  });

  @override
  List<Object?> get props => [contactId, userId, name, phone, relationship];
}
