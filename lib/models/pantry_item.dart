import 'package:flutter/cupertino.dart';

class PantryItem {
  final String id;
  final String categoryId;
  final String name;
  final int quantity;
  final double price;

  const PantryItem(

  {

  required this.id,
  required this.categoryId,
  required this.name,
  required this.quantity,
  required this.price,
});

  double get totalValue => quantity * price;
}


