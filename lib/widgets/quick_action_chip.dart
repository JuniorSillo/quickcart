
import 'package:flutter/material.dart';

class QuickActionChip extends StatelessWidget {

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const QuickActionChip({
    required this.label,
    required this.icon,
    required this.onTap,
    required this.backgroundColor,
    required this.foregroundColor,
});

@override
Widget build(BuildContext context) {

  final bg = backgroundColor ?? Theme.of(context).colorScheme.primaryContainer;
  final fg = foregroundColor ?? Theme.of(context).colorScheme.onPrimaryContainer;

  return Material(

    color: Colors.transparent,
    child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(16),
),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: fg, size: 18),

                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(color: fg, fontWeight: FontWeight.w600),
                ),
              ],
            ),
        ),
    ),
  );
}
}
