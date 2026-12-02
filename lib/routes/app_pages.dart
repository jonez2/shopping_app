import 'package:get/get.dart';
import 'package:shopping_app/routes/app_routes.dart';
import 'package:shopping_app/screens/onboarding_screen.dart';
import 'package:shopping_app/screens/home_screen.dart';
import 'package:shopping_app/screens/add_item_screen.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingScreen(),
    ),

    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
    ),

    GetPage(
      name: AppRoutes.addItem,
      page: () => const AddItemScreen(),
    ),
  ];
}