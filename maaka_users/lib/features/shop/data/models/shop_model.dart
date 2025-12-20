class ShopModel {
  final String id;
  final String name;
  final String type; // 'Grocery', 'Meat', etc.
  final double rating;
  final double distance; // in km
  final int timeInMins;
  final bool isOpen;
  final String statusText; // 'OPEN', 'CLOSED'
  final String description;
  final String imageUrl;

  const ShopModel({
    required this.id,
    required this.name,
    required this.type,
    required this.rating,
    required this.distance,
    required this.timeInMins,
    required this.isOpen,
    required this.statusText,
    required this.description,
    required this.imageUrl,
  });
}
