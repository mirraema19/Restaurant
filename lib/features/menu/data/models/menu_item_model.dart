import 'package:hive/hive.dart';
import 'package:surimbo_restaurantes/features/menu/domain/entities/menu_item.dart';

part 'menu_item_model.g.dart';

@HiveType(typeId: 1)
class MenuItemModel extends MenuItem {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final double price;

  @HiveField(4)
  final String category;

  @HiveField(5)
  final String imageUrl;

  MenuItemModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.imageUrl,
  }) : super(
          id: id,
          name: name,
          description: description,
          price: price,
          category: category,
          imageUrl: imageUrl,
        );
}