import 'package:surimbo_restaurantes/features/profile/domain/entities/user_profile.dart';
import 'package:surimbo_restaurantes/features/profile/domain/repositories/profile_repository.dart';

class GetUserProfile {
  final ProfileRepository repository;

  GetUserProfile(this.repository);

  Future<UserProfile> call() async {
    return await repository.getUserProfile();
  }
}