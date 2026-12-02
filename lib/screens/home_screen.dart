import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_app/controllers/theme_controller.dart';
import 'package:shopping_app/controllers/shopping_controller.dart';
import 'package:shopping_app/routes/app_routes.dart';
import 'package:shopping_app/widgets/shopping_summary.dart';
import 'package:shopping_app/widgets/shopping_filters.dart';
import 'package:shopping_app/widgets/shopping_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final shoppingController = Get.find<ShoppingController>();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: AppBar(
        title: const Text(
          'Shopping List',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep_outlined),
            tooltip: 'Clear bought items',
            onPressed: () {
              Get.defaultDialog(
                title: 'Clear bought items',
                middleText: 'Remove all bought items from your list?',
                textCancel: 'Cancel',
                textConfirm: 'Delete',
                buttonColor: Colors.red,
                confirmTextColor: Colors.white,
                onConfirm: () async {
                  await shoppingController.clearBoughtItems();
                  Get.back();
                },
              );
            },
          ),

          Obx(
                () => IconButton(
              onPressed: () async {
                await themeController.toggleTheme();
              },
              icon: Icon(
                themeController.isDarkMode.value
                    ? Icons.light_mode_outlined
                    : Icons.dark_mode_outlined,
              ),
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ShoppingSummary(),

              const SizedBox(height: 14),

              const ShoppingFilters(),

              const SizedBox(height: 8),

              const Expanded(
                child: ShoppingList(),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Get.toNamed(AppRoutes.addItem);
        },
        backgroundColor: isDark
            ? Colors.green.shade900
            : Colors.green.shade200,
        foregroundColor: isDark
            ? Colors.green.shade100
            : Colors.green.shade900,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        icon: const Icon(Icons.add_shopping_cart),
        label: const Text('Add item'),
      ),
    );
  }
}