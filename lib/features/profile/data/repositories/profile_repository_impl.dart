import 'package:surimbo_restaurantes/features/profile/data/datasources/profile_local_datasource.dart';
import 'package:surimbo_restaurantes/features/profile/data/models/user_profile_model.dart';
import 'package:surimbo_restaurantes/features/profile/domain/entities/user_profile.dart';
import 'package:surimbo_restaurantes/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileLocalDataSource localDataSource;

  ProfileRepositoryImpl({required this.localDataSource});

  @override
  Future<UserProfile> getUserProfile() async {
    return await localDataSource.getUserProfile();
  }

  @override
  Future<void> saveUserProfile(UserProfile profile) async {
    final profileModel = UserProfileModel.fromEntity(profile);
    await localDataSource.cacheUserProfile(profileModel);
  }
}