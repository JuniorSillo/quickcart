
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/seed_data.dart';
import '../providers/restock_provider.dart';
import '../routes/app_routes.dart';
import '../routes/route_args.dart';
import '../widgets/category_tile.dart';
import '../widgets/quick_action_chip.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  int _crossAxisCount(double width) {
    if (width >= 1100) return 4;
    if (width >= 700) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    final restock = context.watch<RestockProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('QuickCart'),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, AppRouteNames.settings),
            icon: const Icon(Icons.settings_outlined),
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                onPressed: () => Navigator.pushNamed(context, AppRouteNames.restockList),
                icon: const Icon(Icons.shopping_cart_outlined),
              ),
              if (restock.items.isNotEmpty)
                Positioned(
                  right: 10,
                  top: 10,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${restock.items.length}',
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pantry Categories',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Manage your pantry and build your restock list quickly.'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                QuickActionChip(
                  label: 'Restock List',
                  icon: Icons.list_alt,
                  onTap: () => Navigator.pushNamed(context, AppRouteNames.restockList),
                ),
                QuickActionChip(
                  label: 'Settings',
                  icon: Icons.tune,
                  onTap: () => Navigator.pushNamed(context, AppRouteNames.settings),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return GridView.builder(
                    itemCount: pantryCategories.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: _crossAxisCount(constraints.maxWidth),
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.05,
                    ),
                    itemBuilder: (context, index) {
                      final category = pantryCategories[index];
                      return CategoryTile(
                        category: category,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRouteNames.categoryDetail,
                            arguments: CategoryDetailsArgs(
                              category: category,
                              themeColor: category.themeColor,
                            ),
                          );
                          },
                      );
                      },
                  );
                  },
              ),
            ),
          ],
        ),
      ),
    );
  }
}