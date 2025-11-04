import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:surimbo_restaurantes/features/menu/data/models/menu_item_model.dart';
import 'package:surimbo_restaurantes/features/profile/data/models/user_profile_model.dart';
import 'package:surimbo_restaurantes/features/reservation/data/models/reservation_model.dart';

class HiveSetup {
  static Future<void> init() async {
    final appDocumentDir = await getApplicationDocumentsDirectory();
    await Hive.initFlutter(appDocumentDir.path);

    // Registra aquí tus adaptadores generados
    Hive.registerAdapter(UserProfileModelAdapter());
    Hive.registerAdapter(MenuItemModelAdapter());
    Hive.registerAdapter(ReservationModelAdapter());
  }
}