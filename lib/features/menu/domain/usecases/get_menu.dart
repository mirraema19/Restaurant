import 'package:surimbo_restaurantes/features/menu/domain/entities/menu_item.dart';
import 'package:surimbo_restaurantes/features/menu/domain/repositories/menu_repository.dart';

class GetMenu {
  final MenuRepository repository;

  GetMenu(this.repository);

  Future<List<MenuItem>> call() async {
    return await repository.getMenu();
  }
}