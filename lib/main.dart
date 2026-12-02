import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_app/bindings/shopping_binding.dart';
import 'package:shopping_app/routes/app_pages.dart';
import 'package:shopping_app/routes/app_routes.dart';
import 'package:shopping_app/controllers/shopping_controller.dart';
import 'package:shopping_app/services/storage_service.dart';
import 'package:shopping_app/controllers/theme_controller.dart';
import 'package:shopping_app/themes/app_themes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  ShoppingBinding().dependencies();

  final storage = Get.find<StorageService>();
  final shoppingController = Get.find<ShoppingController>();
  final themeController = Get.find<ThemeController>();

  await shoppingController.loadData();
  await themeController.loadTheme();

  final onboardingDone = await storage.getOnboardingDone();


  runApp(MyApp(onboardingDone: onboardingDone));
}

class MyApp extends StatelessWidget {
  final bool onboardingDone;

  const MyApp({
    super.key,
    required this.onboardingDone,
  });

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shopping App',

      initialRoute: onboardingDone
          ? AppRoutes.home
          : AppRoutes.onboarding,

      getPages: AppPages.pages,

      theme: AppThemes.light,
      darkTheme: AppThemes.dark,
      themeMode: themeController.themeMode,
    );
  }
}
