import 'package:get/get.dart';
import 'package:shopping_app/services/shared_preferences_helper.dart';

class StorageService extends GetxService {
  final helper = SharedPreferencesHelper();

  static const kOnboardingDone = 'onboarding_done';
  static const kItems = 'shopping_items';
  static const kDarkMode = 'dark_mode';

  Future<void> saveOnboardingDone(bool value) async {
    await helper.setBool(kOnboardingDone, value);
  }

  Future<bool> getOnboardingDone() async {
    return await helper.getBool(kOnboardingDone);
  }

  Future<void> saveItems(List<String> items) async {
    await helper.setStringList(kItems, items);
  }

  Future<List<String>> getItems() async {
    return await helper.getStringList(kItems);
  }

  Future<void> saveDarkMode(bool value) async {
    await helper.setBool(kDarkMode, value);
  }

  Future<bool> getDarkMode() async {
    return await helper.getBool(kDarkMode);
  }
}