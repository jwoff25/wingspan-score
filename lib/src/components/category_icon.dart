import 'package:flutter/material.dart';

/// Maps Wingspan score category names to Material icons.
class CategoryIcon extends StatelessWidget {
  const CategoryIcon({
    super.key,
    required this.category,
    this.size = 20,
    this.color,
  });

  final String category;
  final double size;
  final Color? color;

  static IconData iconFor(String category) {
    switch (category) {
      case 'Birds':
        return Icons.flutter_dash;
      case 'Eggs':
        return Icons.egg;
      case 'Food':
        return Icons.restaurant;
      case 'Bonus':
        return Icons.star;
      case 'Goals':
        return Icons.flag;
      case 'Tucked':
        return Icons.layers;
      case 'Total':
        return Icons.emoji_events;
      default:
        return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Icon(
      iconFor(category),
      size: size,
      color: color ?? Theme.of(context).colorScheme.primary,
    );
  }
}
