import 'package:flutter/material.dart';

import '../models/pantry_category.dart';

class CategoryTile extends StatelessWidget {
  final PantryCategory category;
  final VoidCallback onTap;

  const CategoryTile({
  super.key,
  required this.category,
  required this.onTap,
});

  @override
  Widget build(BuildContext context) {

    return Material(

      color: Colors.transparent,
      child: InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(24),
      boxShadow: const [

          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, 4),
),
],

    border: Border.all(
      color: category.themeColor.withOpacity(0.3),
      width: 1.2,
),
),
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [

      CircleAvatar(
          radius: 28,
          backgroundColor: category.themeColor.withOpacity(0.12),
          child: Icon(category.icon, color: category.themeColor, size: 28),
),

const SizedBox(height: 14),
Text(
  category.name,
  textAlign: TextAlign.center,
  style: Theme.of(context).textTheme.titleMedium?.copyWith(

    fontWeight: FontWeight.w700,
  ),
),
],
),
),
),
);
}
}