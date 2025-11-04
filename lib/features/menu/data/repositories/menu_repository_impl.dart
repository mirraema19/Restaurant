import 'package:surimbo_restaurantes/features/menu/data/datasources/menu_local_datasource.dart';
import 'package:surimbo_restaurantes/features/menu/domain/entities/menu_item.dart';
import 'package:surimbo_restaurantes/features/menu/domain/repositories/menu_repository.dart';

class MenuRepositoryImpl implements MenuRepository {
  final MenuLocalDataSource localDataSource;

  MenuRepositoryImpl({required this.localDataSource});

  @override
  Future<List<MenuItem>> getMenu() async {
    return await localDataSource.getMenu();
  }
}