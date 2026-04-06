import 'package:flutter/material.dart';
import 'package:tesp_app/app/app_constants.dart';

class DeliveryOption extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const DeliveryOption({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  IconData _iconForTitle() {
    final lower = title.toLowerCase();
    if (lower.contains('pick')) return Icons.person_pin_circle_outlined;
    if (lower.contains('courier')) return Icons.local_shipping_outlined;
    return Icons.flight_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final color = selected ? accentColor : subColor;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(_iconForTitle(), size: 18, color: color),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: color,
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
            if (selected)
              const Icon(
                Icons.check,
                size: 18,
                color: accentColor,
              ),
          ],
        ),
      ),
    );
  }
}