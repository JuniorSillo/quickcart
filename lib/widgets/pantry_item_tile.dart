import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/pantry_item.dart';
import '../models/restock_item.dart';
import '../providers/restock_provider.dart';

class PantryItemTile extends StatelessWidget {
  final PantryItem item;

  const PantryItemTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RestockProvider>();
    final alreadyAdded = provider.containsItem(item.id);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12),
      ),

child: Row(
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),

const SizedBox(height: 4),
Text('Qty: ${item.quantity} • Price: ${item.price.toStringAsFixed(2)}'),
        ],
      ),
    ),

Material(
  color: Colors.transparent,
  child: InkWell(
    borderRadius: BorderRadius.circular(14),
    onTap: () {
      provider.addToRestock(
        RestockItem(
          id: item.id,
          categoryId: item.categoryId,
          name: item.name,
          quantity: item.quantity,
          price: item.price,
        ),
      );
      },
    child: Ink(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: alreadyAdded ? Colors.green.withOpacity(0.15) : Colors.blue.withOpacity(0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(
        alreadyAdded ? Icons.check_circle : Icons.add_shopping_cart,
        color: alreadyAdded ? Colors.green : Colors.blue,
      ),
    ),
  ),
),
],
),
);
}
}

