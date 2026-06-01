import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sos/data/datasources/auth_remote_data_source.dart';
import 'package:sos/data/repositories/auth_repository_impl.dart';
import 'package:sos/data/repositories/contact_repository_impl.dart';
import 'package:sos/data/repositories/sos_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../presentation/blocs/auth/auth_bloc.dart';
import '../../domain/repositories/contact_repository.dart';
import '../../presentation/blocs/contact/contact_bloc.dart';
import '../utils/location_service.dart';
import '../../domain/repositories/sos_repository.dart';
import '../../presentation/blocs/sos/sos_bloc.dart';

final sl = GetIt.instance; // sl stands for Service Locator

Future<void> init() async {
  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);

  //! Core
  sl.registerLazySingleton(() => LocationService());

  //! Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      firebaseAuth: sl(),
      firestore: sl(),
    ),
  );

  //! Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<ContactRepository>(
    () => ContactRepositoryImpl(firestore: sl()),
  );
  sl.registerLazySingleton<SOSRepository>(
    () => SOSRepositoryImpl(firestore: sl()),
  );

  //! Use cases

  //! Blocs
  sl.registerFactory(() => AuthBloc(authRepository: sl()));
  sl.registerFactory(() => ContactBloc(contactRepository: sl()));
  sl.registerFactory(() => SOSBloc(
        sosRepository: sl(),
        locationService: sl(),
      ));
}
