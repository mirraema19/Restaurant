class UserProfile {
  final String name;
  final String email;
  final String phone;
  final bool isDarkMode;
  final String favoriteZone;

  UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    this.isDarkMode = false,
    this.favoriteZone = 'Interior', // Valor por defecto
  });
}