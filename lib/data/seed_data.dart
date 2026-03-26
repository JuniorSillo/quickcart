
import 'package:flutter/material.dart';

import '../models/pantry_category.dart';
import '../models/pantry_item.dart';

const pantryCategories = [

  PantryCategory(
  id: 'spices',
  name: 'Spices',
  icon: Icons.spa_outlined,
  themeColor: Colors.deepOrangeAccent,
  ),
  PantryCategory(
  id: 'canned',
  name: 'Canned Goods',
  icon: Icons.inventory_2_outlined,
  themeColor: Colors.blue,
  ),
  PantryCategory(
  id: 'snacks',
  name: 'Snacks',
  icon: Icons.cookie_outlined,
  themeColor: Colors.purple,
  ),
  PantryCategory(
  id: 'drinks',
  name: 'Drinks',
  icon: Icons.local_drink_outlined,
  themeColor: Colors.green,

),
];

final pantryItems = <PantryItem>[
  const PantryItem(id: '1', categoryId: 'spices', name: 'MixMasala', quantity: 2, price: 30.00),
  const PantryItem(id: '2', categoryId: 'spices', name: 'Black Pepper', quantity: 1, price: 6.00),
  const PantryItem(id: '3', categoryId: 'canned', name: 'Baked Beans', quantity: 4, price: 45.00),
  const PantryItem(id: '4', categoryId: 'snacks', name: 'Simba Chips', quantity: 3, price: 30.00),
  const PantryItem(id: '5', categoryId: 'drinks', name: 'Coca-cola 2L', quantity: 2, price: 28.00),
];

