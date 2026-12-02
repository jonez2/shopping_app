import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_app/services/storage_service.dart';

class ThemeController extends GetxController {
  final storage = Get.find<StorageService>();

  final isDarkMode = false.obs;

  ThemeMode get themeMode {
    return isDarkMode.value
        ? ThemeMode.dark
        : ThemeMode.light;
  }

  Future<void> loadTheme() async {
    isDarkMode.value = await storage.getDarkMode();
  }

  Future<void> toggleTheme() async {
    isDarkMode.value = !isDarkMode.value;

    Get.changeThemeMode(themeMode);

    await storage.saveDarkMode(isDarkMode.value);
  }
}

