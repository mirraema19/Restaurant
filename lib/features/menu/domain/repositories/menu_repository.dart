import 'package:surimbo_restaurantes/features/menu/domain/entities/menu_item.dart';

abstract class MenuRepository {
  Future<List<MenuItem>> getMenu();
}