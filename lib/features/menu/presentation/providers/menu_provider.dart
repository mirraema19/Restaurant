import 'package:flutter/foundation.dart';
import 'package:surimbo_restaurantes/features/menu/domain/entities/menu_item.dart';
import 'package:surimbo_restaurantes/features/menu/domain/usecases/get_menu.dart';

class MenuProvider extends ChangeNotifier {
  final GetMenu getMenu;

  MenuProvider({required this.getMenu});

  List<MenuItem> _menuItems = [];
  List<MenuItem> get menuItems => _menuItems;
  
  // Getter para agrupar el menú por categorías
  Map<String, List<MenuItem>> get categorizedMenu {
    final map = <String, List<MenuItem>>{};
    for (var item in _menuItems) {
      // Si la categoría no existe en el mapa, la crea
      (map[item.category] ??= []).add(item);
    }
    return map;
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadMenu() async {
    _setLoading(true);
    _menuItems = await getMenu();
    _setLoading(false);
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
} // <-- ¡LA LLAVE DE CIERRE FALTANTE ESTABA AQUÍ!