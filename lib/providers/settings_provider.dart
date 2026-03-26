
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
static const _budgetKey = 'budget_limit';
static const _currencyKey = 'currency_symbol';

double _budgetLimit = 0.0;
String _currencySymbol = '\R';

double get budgetLimit => _budgetLimit;
String get currencySymbol => _currencySymbol;

Future<void> loadPreferences() async {
  final prefs = await SharedPreferences.getInstance();

  final storedBudget = prefs.getDouble(_budgetKey);
  final storedCurrency = prefs.getString(_currencyKey);

if (storedBudget == null || storedBudget.isNaN || storedBudget < 0) {
_budgetLimit = 0.0;
await prefs.setDouble(_budgetKey, _budgetLimit);
} else {
_budgetLimit = storedBudget;
}

if (storedCurrency == null || storedCurrency.trim().isEmpty) {
_currencySymbol = '\R';
await prefs.setString(_currencyKey, _currencySymbol);
} else {
_currencySymbol = storedCurrency;
}

notifyListeners();
}

void updateBudgetInMemory(double value) {
_budgetLimit = value < 0 ? 0.0 : value;
notifyListeners();
}

Future<void> saveBudgetLimit(double value) async {
final prefs = await SharedPreferences.getInstance();
_budgetLimit = value < 0 ? 0.0 : value;
await prefs.setDouble(_budgetKey, _budgetLimit);
notifyListeners();
}

Future<void> saveCurrencySymbol(String value) async {
final prefs = await SharedPreferences.getInstance();
_currencySymbol = value.trim().isEmpty ? '\R' : value.trim();
await prefs.setString(_currencyKey, _currencySymbol);
notifyListeners();
}
}
