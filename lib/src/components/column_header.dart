import 'package:flutter/material.dart';

class ColumnHeader extends StatelessWidget {
  const ColumnHeader({
    super.key,
    required this.cellWidth,
    required this.text,
    this.isWinner = false,
  });

  final double cellWidth;
  final String text;
  final bool isWinner;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: cellWidth,
      child: Text(
        text,
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
        textAlign: TextAlign.center,
        style: theme.textTheme.labelLarge?.copyWith(
          fontWeight: isWinner ? FontWeight.w800 : FontWeight.w700,
          color: isWinner ? theme.colorScheme.tertiary : null,
        ),
      ),
    );
  }
}
