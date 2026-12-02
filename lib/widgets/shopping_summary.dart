import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_app/controllers/shopping_controller.dart';

class ShoppingSummary extends GetView<ShoppingController> {
  const ShoppingSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    final textColor = isDark
        ? Colors.green.shade900
        : Colors.white;

    final labelColor = isDark
        ? Colors.green.shade800
        : Colors.green.shade100;

    return Obx(
          () => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),

        decoration: BoxDecoration(
          color: isDark
              ? Colors.green.shade200
              : Colors.green.shade800,
          borderRadius: BorderRadius.circular(20),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${controller.completedCount} of '
                  '${controller.items.length} items in the cart',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),

            const SizedBox(height: 12),

            LinearProgressIndicator(
              value: controller.progress,
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
              backgroundColor: isDark
                  ? Colors.green.shade300
                  : Colors.green.shade400,
              color: isDark
                  ? Colors.green.shade900
                  : Colors.white,
            ),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Estimated total',
                      style: TextStyle(
                        color: labelColor,
                        fontSize: 12,
                      ),
                    ),

                    Text(
                      '₦${controller.estimatedTotal.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Still to spend',
                      style: TextStyle(
                        color: labelColor,
                        fontSize: 12,
                      ),
                    ),

                    Text(
                      '₦${controller.stillToSpend.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}