import 'package:hive/hive.dart';
import 'package:surimbo_restaurantes/features/menu/data/models/menu_item_model.dart';

abstract class MenuLocalDataSource {
  Future<List<MenuItemModel>> getMenu();
  Future<void> populateInitialMenu(List<MenuItemModel> menu);
}

class MenuLocalDataSourceImpl implements MenuLocalDataSource {
  final Box<MenuItemModel> box;

  MenuLocalDataSourceImpl({required this.box});
  
  @override
  Future<List<MenuItemModel>> getMenu() async {
    if (box.isEmpty) {
      // Si la base de datos está vacía, la poblamos con datos iniciales.
      await populateInitialMenu(_getInitialMenuItems());
    }
    return box.values.toList();
  }

  @override
  Future<void> populateInitialMenu(List<MenuItemModel> menu) async {
    final Map<String, MenuItemModel> menuMap = { for (var item in menu) item.id : item };
    await box.putAll(menuMap);
  }

  // Datos de ejemplo para poblar el menú la primera vez
  List<MenuItemModel> _getInitialMenuItems() {
    return [
      MenuItemModel(id: '1', name: 'Tacos al Pastor', description: 'Deliciosos tacos con carne de cerdo marinada.', price: 25.0, category: 'Platos Fuertes', imageUrl: 'assets/tacos.jpg'),
      MenuItemModel(id: '2', name: 'Guacamole', description: 'Aguacate fresco con pico de gallo y totopos.', price: 80.0, category: 'Entradas', imageUrl: 'assets/guacamole.jpg'),
      MenuItemModel(id: '3', name: 'Flan Napolitano', description: 'Postre cremoso de caramelo.', price: 60.0, category: 'Postres', imageUrl: 'assets/flan.jpg'),
      MenuItemModel(id: '4', name: 'Agua de Horchata', description: 'Bebida refrescante de arroz y canela.', price: 30.0, category: 'Bebidas', imageUrl: 'assets/horchata.jpg'),
      MenuItemModel(id: '5', name: 'Sopa de Tortilla', description: 'Caldo de jitomate con tiras de tortilla frita.', price: 75.0, category: 'Entradas', imageUrl: 'assets/sopa.jpg'),
      MenuItemModel(id: '6', name: 'Enchiladas Suizas', description: 'Tortillas de maíz rellenas de pollo, bañadas en salsa verde.', price: 120.0, category: 'Platos Fuertes', imageUrl: 'assets/enchiladas.jpg'),
    ];
  }
}