import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity?> getCurrentUser();
  Future<UserEntity> loginWithEmail(String email, String password);
  Future<UserEntity> registerWithEmail({
    required String name,
    required String email,
    required String password,
    required String phone,
  });
  Future<void> logout();
}
