

import 'package:flutter/material.dart';

import '../data/seed_data.dart';
import '../routes/app_routes.dart';
import '../routes/route_args.dart';
import '../widgets/pantry_item_tile.dart';
import '../widgets/quick_action_chip.dart';

class CategoryDetailScreen extends StatelessWidget {
  final CategoryDetailsArgs args;

  const CategoryDetailScreen({
    required this.args
  });

  @override
  Widget build(BuildContext context) {
    final brightness = ThemeData.estimateBrightnessForColor(args.themeColor);
    final foreground = brightness == Brightness.dark ? Colors.white : Colors.black;

    final items = pantryItems
    .where((item) => item.categoryId == args.category.id)
    .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: args.themeColor,
        foregroundColor: foreground,
        title: Text(args.category.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            QuickActionChip(
              label: 'Add Custom Item',
              icon: Icons.add,
              backgroundColor: args.themeColor.withOpacity(0.15),
              foregroundColor: args.themeColor,
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRouteNames.addItem,
                  arguments: AddItemArgs(category: args.category),
                );
                },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return PantryItemTile(item: items[index]);
                  },
              ),
            ),
          ],
        ),
      ),
    );
  }
}