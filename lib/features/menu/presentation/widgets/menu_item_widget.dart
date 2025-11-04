import 'package:intl/intl.dart'; // <-- LA CORRECCIÓN ESTÁ AQUÍ
import 'package:flutter/material.dart';
import 'package:surimbo_restaurantes/features/menu/domain/entities/menu_item.dart';

class MenuItemWidget extends StatelessWidget {
  final MenuItem item;
  const MenuItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final priceFormat = NumberFormat.currency(locale: 'es_MX', symbol: '\$');
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(item.description, style: Theme.of(context).textTheme.bodySmall),
      trailing: Text(priceFormat.format(item.price), style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold)),
      // Descomenta la siguiente sección si tienes imágenes en la carpeta assets
      // leading: ClipRRect(
      //   borderRadius: BorderRadius.circular(8),
      //   child: Image.asset(item.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
      // ),
    );
  }
}