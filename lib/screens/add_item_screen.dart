import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_app/controllers/shopping_controller.dart';
import 'package:shopping_app/models/shopping_item_model.dart';
import 'package:shopping_app/utils/categories.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final priceController = TextEditingController();

  final shoppingController = Get.find<ShoppingController>();

  int quantity = 1;

  String selectedCategory = kCategories.first;

  ShoppingItemModel? editingItem;

  bool get isEditing => editingItem != null;

  @override
  void initState() {
    super.initState();

    final arg = Get.arguments;

    if (arg is ShoppingItemModel) {
      editingItem = arg;
      nameController.text = arg.name;
      priceController.text = arg.price.toString();
      quantity = arg.quantity;
      selectedCategory = arg.category;
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    super.dispose();
  }

  Future<void> saveItem() async {
    if (!formKey.currentState!.validate()) return;

    final name = nameController.text.trim();
    final price = double.tryParse(priceController.text) ?? 0.0;

    if (isEditing) {
      final updatedItem = editingItem!.copyWith(
        name: name,
        price: price,
        quantity: quantity,
        category: selectedCategory,
      );

      await shoppingController.updateItem(updatedItem);
    } else {
      final newItem = ShoppingItemModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: name,
        category: selectedCategory,
        quantity: quantity,
        price: price,
      );

      await shoppingController.addItem(newItem);
      shoppingController.setFilter('All');
    }

    Get.back();
  }

  void deleteItem() {
    Get.defaultDialog(
      title: 'Delete item',
      middleText: 'Are you sure you want to delete this item?',
      textCancel: 'Cancel',
      textConfirm: 'Delete',
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () async {
        await shoppingController.deleteItem(editingItem!.id);

        Get.back();
        Get.back();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: AppBar(
        title: Text(
          isEditing ? 'Edit item' : 'Add item',
        ),

        actions: [
          if (isEditing)
            IconButton(
              onPressed: deleteItem,
              icon: const Icon(
                Icons.delete_outline,
                color: Colors.red,
              ),
            ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Form(
            key: formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),

                TextFormField(
                  controller: nameController,

                  decoration: const InputDecoration(
                    labelText: 'Item name',
                    hintText: 'e.g. Palm oil (1L)',
                    prefixIcon: Icon(Icons.shopping_bag_outlined),
                    border: OutlineInputBorder(),
                  ),

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter an item name';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: priceController,

                  keyboardType:
                  const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  decoration: const InputDecoration(
                    labelText: 'Price per unit (optional)',
                    prefixIcon: Icon(Icons.payments_outlined),
                    prefixText: '₦ ',
                    border: OutlineInputBorder(),
                  ),

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return null;
                    }

                    final price = double.tryParse(value);

                    if (price == null ||
                        !price.isFinite ||
                        price < 0) {
                      return 'Please enter a valid price';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 24),

                const Text(
                  'Quantity',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: isDark
                          ? Colors.green.shade900
                          : Colors.green.shade100,

                      child: IconButton(
                        onPressed: quantity > 1
                            ? () {
                          setState(() {
                            quantity--;
                          });
                        }
                            : null,

                        icon: const Icon(Icons.remove),

                        color: isDark
                            ? Colors.green.shade100
                            : Colors.green.shade900,
                      ),
                    ),

                    const SizedBox(width: 24),

                    Text(
                      '$quantity',
                      style: const TextStyle(
                        fontSize: 22,
                      ),
                    ),

                    const SizedBox(width: 24),

                    CircleAvatar(
                      backgroundColor: isDark
                          ? Colors.green.shade900
                          : Colors.green.shade100,

                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            quantity++;
                          });
                        },

                        icon: const Icon(Icons.add),

                        color: isDark
                            ? Colors.green.shade100
                            : Colors.green.shade900,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                const Text(
                  'Category',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 8),

                Wrap(
                  spacing: 8,
                  runSpacing: 4,

                  children: kCategories.map((category) {
                    final isSelected =
                        selectedCategory == category;

                    return ChoiceChip(
                      label: Text(category),

                      avatar: Icon(
                        iconFor(category),
                        size: 16,
                        color: colorFor(category),
                      ),

                      selected: isSelected,

                      showCheckmark: false,

                      selectedColor: isDark
                          ? Colors.green.shade900
                          : Colors.green.shade100,

                      backgroundColor:
                      theme.scaffoldBackgroundColor,

                      labelStyle: TextStyle(
                        fontSize: 12,
                        color: theme.colorScheme.onSurface,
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
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                    );
                  }).toList(),
                ),

                const SizedBox(height: 28),

                SizedBox(
                  width: double.infinity,
                  height: 54,

                  child: ElevatedButton.icon(
                    onPressed: saveItem,

                    icon: const Icon(Icons.check),

                    label: Text(
                      isEditing ? 'Save changes' : 'Add to list',
                      style: const TextStyle(fontSize: 16),
                    ),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark
                          ? Colors.green.shade200
                          : Colors.green.shade800,

                      foregroundColor: isDark
                          ? Colors.green.shade900
                          : Colors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}