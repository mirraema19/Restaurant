class MenuItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category; // 'Entradas', 'Platos Fuertes', 'Postres', 'Bebidas'
  final String imageUrl; // Ruta local o URL

  MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.imageUrl,
  });
}