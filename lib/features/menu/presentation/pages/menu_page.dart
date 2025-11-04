import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:surimbo_restaurantes/features/menu/presentation/providers/menu_provider.dart';
import 'package:surimbo_restaurantes/features/menu/presentation/widgets/category_section.dart'; // Usando el widget refactorizado

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Usamos 'watch' para que la UI se reconstruya si los datos cambian
    final menuProvider = context.watch<MenuProvider>();
    final categorizedMenu = menuProvider.categorizedMenu;
    final categories = categorizedMenu.keys.toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Nuestro Menú')),
      body: menuProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final items = categorizedMenu[category]!;
                // Usamos el widget especializado para mantener esta página limpia
                return CategorySection(
                  categoryTitle: category,
                  items: items,
                );
              },
            ),
    );
  }
}