import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel?> getCurrentUser();
  Future<UserModel> loginWithEmail(String email, String password);
  Future<UserModel> registerWithEmail({
    required String name,
    required String email,
    required String password,
    required String phone,
  });
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firestore,
  });

  @override
  Future<UserModel?> getCurrentUser() async {
    final user = firebaseAuth.currentUser;
    if (user != null) {
      final doc = await firestore.collection('users').doc(user.uid).get();
      if (doc.exists) {
        return UserModel.fromMap(doc.data()!, doc.id);
      }
    }
    return null;
  }

  @override
  Future<UserModel> loginWithEmail(String email, String password) async {
    final credential = await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final doc = await firestore.collection('users').doc(credential.user!.uid).get();
    return UserModel.fromMap(doc.data()!, doc.id);
  }

  @override
  Future<UserModel> registerWithEmail({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    final credential = await firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    
    final userModel = UserModel(
      userId: credential.user!.uid,
      name: name,
      email: email,
      phone: phone,
      profileImage: '',
      createdAt: DateTime.now(),
    );

    await firestore.collection('users').doc(userModel.userId).set(userModel.toMap());
    return userModel;
  }

  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();
  }
}
