import 'package:flutter/material.dart';

class AccessibleChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  const AccessibleChip({
    super.key,
    required this.icon,
    required this.label,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final bg = color ?? Theme.of(context).colorScheme.secondary;
    return Semantics(
      label: label,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: bg.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: bg, width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: bg),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(color: bg, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}