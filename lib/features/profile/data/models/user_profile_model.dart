import 'package:hive/hive.dart';
import 'package:surimbo_restaurantes/features/profile/domain/entities/user_profile.dart';

part 'user_profile_model.g.dart';

@HiveType(typeId: 0)
class UserProfileModel extends UserProfile {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String email;

  @HiveField(2)
  final String phone;

  @HiveField(3)
  final bool isDarkMode;

  @HiveField(4)
  final String favoriteZone;

  UserProfileModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.isDarkMode,
    required this.favoriteZone,
  }) : super(
          name: name,
          email: email,
          phone: phone,
          isDarkMode: isDarkMode,
          favoriteZone: favoriteZone,
        );

  factory UserProfileModel.fromEntity(UserProfile entity) {
    return UserProfileModel(
      name: entity.name,
      email: entity.email,
      phone: entity.phone,
      isDarkMode: entity.isDarkMode,
      favoriteZone: entity.favoriteZone,
    );
  }
}