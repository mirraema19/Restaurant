import 'package:surimbo_restaurantes/features/profile/domain/entities/user_profile.dart';
import 'package:surimbo_restaurantes/features/profile/domain/repositories/profile_repository.dart';

class SaveUserProfile {
  final ProfileRepository repository;

  SaveUserProfile(this.repository);

  Future<void> call(UserProfile profile) async {
    return await repository.saveUserProfile(profile);
  }
}