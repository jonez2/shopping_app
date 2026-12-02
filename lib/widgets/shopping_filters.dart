import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_app/controllers/shopping_controller.dart';

class ShoppingFilters extends GetView<ShoppingController> {
  const ShoppingFilters({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final filters = ['All', 'To buy', 'Bought'];

    return Obx(
          () => Wrap(
        spacing: 8,
        children: filters.map((filter) {
          final isSelected =
              controller.selectedFilter.value == filter;

          return ChoiceChip(
            label: Text(filter),

            selected: isSelected,

            showCheckmark: true,

            checkmarkColor: isDark
                ? Colors.green.shade100
                : Colors.green.shade900,

            selectedColor: isDark
                ? Colors.green.shade900
                : Colors.green.shade100,

            backgroundColor: theme.scaffoldBackgroundColor,

            labelStyle: TextStyle(
              fontSize: 13,
              color: isSelected
                  ? isDark
                  ? Colors.green.shade100
                  : Colors.green.shade900
                  : theme.colorScheme.onSurface,
            ),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),

            side: BorderSide(
              color: isSelected
                  ? Colors.transparent
                  : Colors.grey,
            ),

            onSelected: (selected) {
              controller.setFilter(filter);
            },
          );
        }).toList(),
      ),
    );
  }
}