import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:quickcart/app.dart';
import 'package:quickcart/providers/restock_provider.dart';
import 'package:quickcart/providers/settings_provider.dart';

void main() {
  testWidgets('QuickCart app loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => RestockProvider()),
          ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ],
        child: const QuickCartApp(),
      ),
    );

    // Verify app builds
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}