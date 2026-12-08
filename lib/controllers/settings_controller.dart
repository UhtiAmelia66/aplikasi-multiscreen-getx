
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SettingsController extends GetxController {
  final GetStorage storage = GetStorage();

  final RxBool isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();

    isDarkMode.value =
        storage.read<bool>('isDarkMode') ?? false;
  }

  void changeTheme(bool value) {
    isDarkMode.value = value;

    storage.write('isDarkMode', value);

    Get.changeThemeMode(
      value ? ThemeMode.dark : ThemeMode.light,
    );
  }
}
