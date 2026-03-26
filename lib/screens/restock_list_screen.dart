import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/restock_provider.dart';
import '../providers/settings_provider.dart';


class RestockListScreen extends StatelessWidget {

  const RestockListScreen({super.key});


  @override
  Widget build(BuildContext context) {
    final restock = context.watch<RestockProvider>();
    final settings = context.watch<SettingsProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Restock List')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Estimated Total: ${settings.currencySymbol}${restock.totalEstimatedCost.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Budget Limit: ${settings.currencySymbol}${settings.budgetLimit.toStringAsFixed(2)}'),
            const SizedBox(height: 16),
            Expanded(
              child: restock.items.isEmpty
                  ? const Center(child: Text('No items in the restock list yet.'))
                  : ListView.builder(
                itemCount: restock.items.length,
                itemBuilder: (context, index) {
                  final item = restock.items[index];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(item.name),
                    subtitle: Text('Qty: ${item.quantity} • ${item.categoryId}'),
                    trailing: Text(
                      '${settings.currencySymbol}${item.totalCost.toStringAsFixed(2)}',
                    ),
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

