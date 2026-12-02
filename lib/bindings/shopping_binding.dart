import 'package:get/get.dart';
import 'package:shopping_app/controllers/shopping_controller.dart';
import 'package:shopping_app/repositories/shopping_repository.dart';
import 'package:shopping_app/services/storage_service.dart';
import 'package:shopping_app/controllers/theme_controller.dart';

class ShoppingBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(StorageService(), permanent: true);

    Get.put(ShoppingRepository(), permanent: true);

    Get.put(ShoppingController(), permanent: true);

    Get.put(ThemeController(), permanent: true);
  }
}