
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/settings_controller.dart';

class SettingsPage extends GetView<SettingsController> {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(
          () => Card(
            child: SwitchListTile(
              secondary: Icon(
                controller.isDarkMode.value
                    ? Icons.dark_mode
                    : Icons.light_mode,
                color: Colors.pink,
              ),
              title: const Text(
                'Mode Gelap',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                controller.isDarkMode.value
                    ? 'Mode Gelap Aktif'
                    : 'Mode Terang Aktif',
              ),
              value: controller.isDarkMode.value,
              onChanged: controller.changeTheme,
            ),
          ),
        ),
      ),
    );
  }
}
