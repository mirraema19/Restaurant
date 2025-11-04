import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:surimbo_restaurantes/features/menu/data/datasources/menu_local_datasource.dart';
import 'package:surimbo_restaurantes/features/menu/data/repositories/menu_repository_impl.dart';
import 'package:surimbo_restaurantes/features/menu/domain/repositories/menu_repository.dart';
import 'package:surimbo_restaurantes/features/menu/domain/usecases/get_menu.dart';
import 'package:surimbo_restaurantes/features/menu/presentation/providers/menu_provider.dart';
import 'package:surimbo_restaurantes/features/profile/data/datasources/profile_local_datasource.dart';
import 'package:surimbo_restaurantes/features/profile/data/models/user_profile_model.dart';
import 'package:surimbo_restaurantes/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:surimbo_restaurantes/features/profile/domain/repositories/profile_repository.dart';
import 'package:surimbo_restaurantes/features/profile/domain/usecases/get_user_profile.dart';
import 'package:surimbo_restaurantes/features/profile/domain/usecases/save_user_profile.dart';
import 'package:surimbo_restaurantes/features/profile/presentation/providers/profile_provider.dart';
import 'package:surimbo_restaurantes/features/reservation/data/datasources/reservation_local_datasource.dart';
import 'package:surimbo_restaurantes/features/reservation/data/models/reservation_model.dart';
import 'package:surimbo_restaurantes/features/reservation/data/repositories/reservation_repository_impl.dart';
import 'package:surimbo_restaurantes/features/reservation/domain/repositories/reservation_repository.dart';
import 'package:surimbo_restaurantes/features/reservation/domain/usecases/check_availability.dart';
import 'package:surimbo_restaurantes/features/reservation/domain/usecases/create_reservation.dart';
import 'package:surimbo_restaurantes/features/reservation/domain/usecases/get_reservations.dart';
import 'package:surimbo_restaurantes/features/reservation/presentation/providers/reservation_provider.dart';

import 'features/menu/data/models/menu_item_model.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features
  _initProfile();
  _initMenu();
  _initReservation();

  // External
  final userProfileBox = await Hive.openBox<UserProfileModel>('user_profile');
  sl.registerLazySingleton(() => userProfileBox);

  final menuBox = await Hive.openBox<MenuItemModel>('menu_items');
  sl.registerLazySingleton(() => menuBox);

  final reservationBox = await Hive.openBox<ReservationModel>('reservations');
  sl.registerLazySingleton(() => reservationBox);
}

void _initProfile() {
  // Provider
  sl.registerFactory(() => ProfileProvider(getUserProfile: sl(), saveUserProfile: sl()));

  // Usecases
  sl.registerLazySingleton(() => GetUserProfile(sl()));
  sl.registerLazySingleton(() => SaveUserProfile(sl()));

  // Repository
  sl.registerLazySingleton<ProfileRepository>(() => ProfileRepositoryImpl(localDataSource: sl()));

  // Datasource
  sl.registerLazySingleton<ProfileLocalDataSource>(() => ProfileLocalDataSourceImpl(box: sl()));
}

void _initMenu() {
  // Provider
  sl.registerFactory(() => MenuProvider(getMenu: sl()));

  // Usecase
  sl.registerLazySingleton(() => GetMenu(sl()));

  // Repository
  sl.registerLazySingleton<MenuRepository>(() => MenuRepositoryImpl(localDataSource: sl()));

  // Datasource
  sl.registerLazySingleton<MenuLocalDataSource>(() => MenuLocalDataSourceImpl(box: sl()));
}

void _initReservation() {
  // Provider
  sl.registerFactory(() => ReservationProvider(
        getReservations: sl(),
        createReservation: sl(),
        checkAvailability: sl(),
      ));

  // Usecases
  sl.registerLazySingleton(() => GetReservations(sl()));
  sl.registerLazySingleton(() => CreateReservation(sl()));
  sl.registerLazySingleton(() => CheckAvailability(sl()));

  // Repository
  sl.registerLazySingleton<ReservationRepository>(() => ReservationRepositoryImpl(localDataSource: sl()));

  // Datasource
  sl.registerLazySingleton<ReservationLocalDataSource>(() => ReservationLocalDataSourceImpl(box: sl()));
}