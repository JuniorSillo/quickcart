import 'package:flutter/material.dart';

import '../screens/add_item_screen.dart';
import '../screens/category_detail_screen.dart';
import '../screens/restock_list_screen.dart';
import '../screens/settings_screen.dart';
import 'route_args.dart';

class AppRouteNames {
static const categoryDetail = '/category-detail';
static const addItem = '/add-item';
static const restockList = '/restock-list';
static const settings = '/settings';
}

class AppRoutes {
static Route<dynamic> onGenerateRoute(RouteSettings settings) {
switch (settings.name) {
case AppRouteNames.categoryDetail:
final args = settings.arguments as CategoryDetailsArgs;
return MaterialPageRoute(
builder: (_) => CategoryDetailScreen(args: args),
);
case AppRouteNames.addItem:
final args = settings.arguments as AddItemArgs;
return MaterialPageRoute(
builder: (_) => AddItemScreen(args: args),
);
case AppRouteNames.restockList:
return MaterialPageRoute(builder: (_) => const RestockListScreen());
case AppRouteNames.settings:
return MaterialPageRoute(builder: (_) => const SettingsScreen());
default:
return MaterialPageRoute(
builder: (_) => const Scaffold(
body: Center(child: Text('Route not found')),
),
);
}
}
}