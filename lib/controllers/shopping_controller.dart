import 'package:get/get.dart';
import 'package:shopping_app/models/shopping_item_model.dart';
import 'package:shopping_app/repositories/shopping_repository.dart';

class ShoppingController extends GetxController {
  final repository = Get.find<ShoppingRepository>();

  final items = <ShoppingItemModel>[].obs;
  final selectedFilter = 'All'.obs;

  Future<void> loadData() async {
    final savedItems = await repository.loadItems();
    items.assignAll(savedItems);
  }

  Future<void> addItem(ShoppingItemModel item) async {
    items.add(item);
    await repository.saveItems(items);
  }

  Future<void> deleteItem(String id) async {
    items.removeWhere((item) => item.id == id);
    await repository.saveItems(items);
  }

  Future<void> clearBoughtItems() async {
    items.removeWhere((item) => item.isBought);
    await repository.saveItems(items);
  }

  Future<void> updateItem(
      ShoppingItemModel updatedItem,
      ) async {
    final index = items.indexWhere(
          (item) => item.id == updatedItem.id,
    );

    if (index != -1) {
      items[index] = updatedItem;
      await repository.saveItems(items);
    }
  }

  Future<void> toggleBought(ShoppingItemModel item) async {
    await updateItem(
      item.copyWith(isBought: !item.isBought),
    );
  }

  int get completedCount {
    return items.where((item) => item.isBought).length;
  }

  double get progress {
    if (items.isEmpty) {
      return 0.0;
    }

    return completedCount / items.length;
  }

  double get estimatedTotal {
    double total = 0.0;

    for (final item in items) {
      total += item.totalPrice;
    }

    return total;
  }

  double get stillToSpend {
    double total = 0.0;

    for (final item in items) {
      if (!item.isBought) {
        total += item.totalPrice;
      }
    }

    return total;
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }

  List<ShoppingItemModel> get filteredItems {
    if (selectedFilter.value == 'To buy') {
      return items.where((item) => !item.isBought).toList();
    }

    if (selectedFilter.value == 'Bought') {
      return items.where((item) => item.isBought).toList();
    }

    return items.toList();
  }
}