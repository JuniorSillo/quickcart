class RestockItem {
  final String id;
  final String categoryId;
  final String name;
  final int quantity;
  final double price;

  const RestockItem({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.quantity,
    required this.price,
});

  double get totalCost => quantity * price;


}
