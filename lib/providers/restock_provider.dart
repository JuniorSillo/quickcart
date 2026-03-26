import 'package:flutter/foundation.dart';

import '../models/restock_item.dart';

class RestockProvider extends ChangeNotifier {
  final List<RestockItem> _items = [];

  List<RestockItem> get items => List.unmodifiable(_items);

  bool containsItem(String itemId) {
    return _items.any((item) => item.id == itemId);
  }

  void addToRestock(RestockItem newItem) {
    final existingIndex = _items.indexWhere((item) => item.id == newItem.id);

    if (existingIndex >= 0) {
      final existing = _items[existingIndex];
      _items[existingIndex] = existing.copyWith(
        quantity: existing.quantity + newItem.quantity,
      );
    } else {
      _items.add(newItem);
    }

    notifyListeners();
  }

  void removeFromRestock(String itemId) {
    _items.removeWhere((item) => item.id == itemId);
    notifyListeners();
  }

  void clearAll() {
    _items.clear();
    notifyListeners();
  }

  double get totalEstimatedCost {
    return _items.fold(0.0, (sum, item) => sum + item.totalCost);
  }

  Map<String, int> get categoryBreakdown {
    final Map<String, int> breakdown = {};

    for (final item in _items) {
      breakdown[item.categoryId] = (breakdown[item.categoryId] ?? 0) + 1;
    }

    return breakdown;
  }
}