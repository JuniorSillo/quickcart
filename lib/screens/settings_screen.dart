import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/settings_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController _currencyController;

  @override
  void initState() {
    super.initState();
    final provider = context.read<SettingsProvider>();
    _currencyController = TextEditingController(text: provider.currencySymbol);
  }

  @override
  void dispose() {
    _currencyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Budget Limit',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('${settings.currencySymbol}${settings.budgetLimit.toStringAsFixed(2)}'),
            Slider(
              min: 0,
              max: 1000,
              divisions: 100,
              value: settings.budgetLimit.clamp(0, 1000),
              onChanged: (value) {
                settings.updateBudgetInMemory(value);
                },
              onChangeEnd: (value) async {
                await settings.saveBudgetLimit(value);
                },
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _currencyController,
              decoration: const InputDecoration(
                labelText: 'Currency Symbol',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () async {
                  await settings.saveCurrencySymbol(_currencyController.text);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Settings saved')),
                  );
                  },
                child: const Text('Save Currency'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}