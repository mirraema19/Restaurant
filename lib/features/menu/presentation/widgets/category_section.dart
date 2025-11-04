import 'package:flutter/material.dart';
import 'package:surimbo_restaurantes/features/menu/domain/entities/menu_item.dart';
import 'package:surimbo_restaurantes/features/menu/presentation/widgets/menu_item_widget.dart';

class CategorySection extends StatelessWidget {
  final String categoryTitle;
  final List<MenuItem> items;

  const CategorySection({
    super.key,
    required this.categoryTitle,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
          child: Text(
            categoryTitle,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: items.length,
          separatorBuilder: (_, __) => const Divider(indent: 16, endIndent: 16),
          itemBuilder: (context, itemIndex) {
            return MenuItemWidget(item: items[itemIndex]);
          },
        ),
      ],
    );
  }
}