import 'package:flutter/foundation.dart';
import 'package:surimbo_restaurantes/features/profile/domain/entities/user_profile.dart';
import 'package:surimbo_restaurantes/features/profile/domain/usecases/get_user_profile.dart';
import 'package:surimbo_restaurantes/features/profile/domain/usecases/save_user_profile.dart';

class ProfileProvider extends ChangeNotifier {
  final GetUserProfile getUserProfile;
  final SaveUserProfile saveUserProfile;

  ProfileProvider({
    required this.getUserProfile,
    required this.saveUserProfile,
  });

  UserProfile? _userProfile;
  UserProfile? get userProfile => _userProfile;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool get isDarkMode => _userProfile?.isDarkMode ?? false;

  Future<void> loadProfile() async {
    _setLoading(true);
    _userProfile = await getUserProfile();
    _setLoading(false);
  }

  Future<void> updateProfile(UserProfile profile) async {
    await saveUserProfile(profile);
    _userProfile = profile;
    notifyListeners();
  }
  
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}