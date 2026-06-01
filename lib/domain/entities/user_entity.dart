import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String userId;
  final String name;
  final String email;
  final String phone;
  final String profileImage;
  final DateTime createdAt;

  const UserEntity({
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImage,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [userId, name, email, phone, profileImage, createdAt];
}
