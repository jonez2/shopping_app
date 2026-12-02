import 'package:flutter/material.dart';

const List<String> kCategories = [
  'Produce',
  'Dairy',
  'Meat & Fish',
  'Bakery',
  'Drinks',
  'Household',
];

const Map<String, IconData> kCategoryIcons = {
  'Produce': Icons.eco,
  'Dairy': Icons.local_drink,
  'Meat & Fish': Icons.set_meal,
  'Bakery': Icons.bakery_dining,
  'Drinks': Icons.local_cafe,
  'Household': Icons.cleaning_services,
};

const Map<String, Color> kCategoryColors = {
  'Produce': Colors.green,
  'Dairy': Colors.orange,
  'Meat & Fish': Colors.red,
  'Bakery': Colors.brown,
  'Drinks': Colors.blue,
  'Household': Colors.purple,
};

IconData iconFor(String category) {
  return kCategoryIcons[category] ?? Icons.shopping_basket;
}

Color colorFor(String category) {
  return kCategoryColors[category] ?? Colors.grey;
}