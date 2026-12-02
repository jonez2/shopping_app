import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_app/controllers/shopping_controller.dart';
import 'package:shopping_app/widgets/shopping_tile.dart';
import 'package:shopping_app/widgets/empty_state.dart';

class ShoppingList extends GetView<ShoppingController> {
  const ShoppingList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final items = controller.filteredItems;

      if (items.isEmpty) {
        return EmptyState(
          isListEmpty: controller.items.isEmpty,
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.only(bottom: 80),
        itemCount: items.length,

        itemBuilder: (context, index) {
          final item = items[index];

          return ShoppingTile(item: item);
        },
      );
    });
  }
}