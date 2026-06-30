import 'package:get_it/get_it.dart';

import 'core/database/app_database.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  //==============================
  // CORE
  //==============================
  sl.registerLazySingleton<AppDatabase>(() => AppDatabase.instance);

  //==============================
  // FEATURES
  //==============================
  // await _initSplashFeature();
  // await _initAuthFeature();
  // await _initAdminFeature();
  // await _initSellerFeature();
}

// Future<void> _initAuthFeature() async {
//   // AuthCubit - LazySingleton (shared app-wide for session state)
//   sl.registerLazySingleton<AuthCubit>(
//     () => AuthCubit(
//       signInUser: sl(),
//       signUpUser: sl(),
//       signOutUser: sl(),
//       getCurrentUser: sl(),
//       cacheManager: sl(),
//     ),
//   );
//
//   // UseCases - LazySingleton
//   sl.registerLazySingleton<SignInUser>(() => SignInUser(sl()));
//   sl.registerLazySingleton<SignUpUser>(() => SignUpUser(sl()));
//   sl.registerLazySingleton<SignOutUser>(() => SignOutUser(sl()));
//   sl.registerLazySingleton<GetCurrentUser>(() => GetCurrentUser(sl()));
//   sl.registerLazySingleton<CreateSeller>(() => CreateSeller(sl()));
//   sl.registerLazySingleton<GetAllSellers>(() => GetAllSellers(sl()));
//   sl.registerLazySingleton<UpdateSellerStatus>(() => UpdateSellerStatus(sl()));
//   sl.registerLazySingleton<UpdateSellerProfile>(
//     () => UpdateSellerProfile(sl()),
//   );
//
//   // Repository - LazySingleton
//   sl.registerLazySingleton<AuthRepository>(
//     () => AuthRepositoryImpl(localDataSource: sl(), passwordHasher: sl()),
//   );
//
//   // DataSources - LazySingleton
//   sl.registerLazySingleton<AuthLocalDataSource>(
//     () => AuthLocalDataSourceImpl(cacheManager: sl(), database: sl()),
//   );
// }

// Future<void> _initSplashFeature() async {
//   sl.registerFactory<SplashCubit>(() => SplashCubit(sl(), sl()));
// }
