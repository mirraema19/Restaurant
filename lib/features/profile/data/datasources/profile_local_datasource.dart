import 'package:hive/hive.dart';
import 'package:surimbo_restaurantes/features/profile/data/models/user_profile_model.dart';

abstract class ProfileLocalDataSource {
  Future<UserProfileModel> getUserProfile();
  Future<void> cacheUserProfile(UserProfileModel profile);
}

class ProfileLocalDataSourceImpl implements ProfileLocalDataSource {
  final Box<UserProfileModel> box;

  ProfileLocalDataSourceImpl({required this.box});

  @override
  Future<void> cacheUserProfile(UserProfileModel profile) async {
    await box.put('userProfile', profile);
  }

  @override
  Future<UserProfileModel> getUserProfile() async {
    final profile = box.get('userProfile');
    if (profile != null) {
      return profile;
    } else {
      // Retorna un perfil por defecto si no existe
      return UserProfileModel(
        name: '',
        email: '',
        phone: '',
        isDarkMode: false,
        favoriteZone: 'Interior',
      );
    }
  }
}