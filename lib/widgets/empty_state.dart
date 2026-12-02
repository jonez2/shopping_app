import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {
  final bool isListEmpty;

  const EmptyState({
    super.key,
    required this.isListEmpty,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_basket_outlined,
            size: 70,
            color: Colors.green.shade300,
          ),

          const SizedBox(height: 16),

          Text(
            'No items here',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark
                  ? Colors.green.shade200
                  : Colors.green.shade900,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            isListEmpty
                ? 'Tap Add item to start shopping.'
                : 'No items match this filter.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}