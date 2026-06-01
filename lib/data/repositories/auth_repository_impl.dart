import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<UserEntity?> getCurrentUser() async {
    try {
      return await remoteDataSource.getCurrentUser();
    } catch (e) {
      throw Exception('Failed to get current user: $e');
    }
  }

  @override
  Future<UserEntity> loginWithEmail(String email, String password) async {
    try {
      return await remoteDataSource.loginWithEmail(email, password);
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  @override
  Future<UserEntity> registerWithEmail({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      return await remoteDataSource.registerWithEmail(
        name: name,
        email: email,
        password: password,
        phone: phone,
      );
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  @override
  Future<void> logout() async {
    await remoteDataSource.logout();
  }
}
