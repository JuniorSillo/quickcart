import 'package:flutter/material.dart';
import '../models/pantry_category.dart';

class CategoryDetailsArgs{
  final PantryCategory category;
  final Color themeColor;

  const CategoryDetailsArgs({
    required this.category,
    required this.themeColor,
});
}

class AddItemArgs{
  final PantryCategory category;

  const AddItemArgs({
    required this.category,
});
}
