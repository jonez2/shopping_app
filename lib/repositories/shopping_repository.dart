import 'dart:convert';
import 'package:get/get.dart';
import 'package:shopping_app/models/shopping_item_model.dart';
import 'package:shopping_app/services/storage_service.dart';

class ShoppingRepository {
  final storage = Get.find<StorageService>();

  Future<void> saveItems(List<ShoppingItemModel> items) async {
    final raw = items.map((item) {
      return jsonEncode(item.toJson());
    }).toList();

    await storage.saveItems(raw);
  }

  Future<List<ShoppingItemModel>> loadItems() async {
    final raw = await storage.getItems();

    return raw.map((item) {
      return ShoppingItemModel.fromJson(jsonDecode(item));
    }).toList();
  }



}