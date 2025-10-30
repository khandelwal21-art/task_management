import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  final _storage = GetStorage();
  final Rx<ThemeMode> themeMode = ThemeMode.light.obs;

  @override
  void onInit() {
    super.onInit();
    loadTheme();
  }

  void loadTheme() {
    final savedTheme = _storage.read('theme_mode') ?? 'light';
    themeMode.value = savedTheme == 'dark' ? ThemeMode.dark : ThemeMode.light;
  }

  void toggleTheme() {
    themeMode.value = themeMode.value == ThemeMode.light 
        ? ThemeMode.dark 
        : ThemeMode.light;
    
    _storage.write('theme_mode', themeMode.value == ThemeMode.dark ? 'dark' : 'light');
    Get.changeThemeMode(themeMode.value);
  }

  bool get isDarkMode => themeMode.value == ThemeMode.dark;
}
