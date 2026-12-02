import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_app/models/shopping_item_model.dart';
import 'package:shopping_app/controllers/shopping_controller.dart';
import 'package:shopping_app/utils/categories.dart';
import 'package:shopping_app/routes/app_routes.dart';

class ShoppingTile extends GetView<ShoppingController> {
  final ShoppingItemModel item;

  const ShoppingTile({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return InkWell(
      onTap: () {
        Get.toNamed(
          AppRoutes.addItem,
          arguments: item,
        );
      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 8,
        ),

        decoration: BoxDecoration(
          color: item.isBought
              ? isDark
              ? Colors.grey.shade900
              : Colors.green.shade50
              : theme.cardColor,
          borderRadius: BorderRadius.circular(16),
        ),

        child: Row(
          children: [
            IconButton(
              onPressed: () async {
                await controller.toggleBought(item);
              },

              icon: Icon(
                item.isBought
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                color: item.isBought
                    ? Colors.green
                    : theme.colorScheme.onSurfaceVariant,
                size: 22,
              ),
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: item.isBought
                          ? Colors.grey
                          : theme.colorScheme.onSurface,
                      decoration: item.isBought
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Row(
                    children: [
                      Icon(
                        iconFor(item.category),
                        size: 13,
                        color: colorFor(item.category),
                      ),

                      const SizedBox(width: 3),

                      Expanded(
                        child: Text(
                          '${item.category} · ${item.quantity} '
                              '× ₦${item.price.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 11,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            Text(
              '₦${item.totalPrice.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: item.isBought
                    ? Colors.grey
                    : isDark
                    ? Colors.green.shade200
                    : Colors.green.shade800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}