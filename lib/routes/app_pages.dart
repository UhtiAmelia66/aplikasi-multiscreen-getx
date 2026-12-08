
import 'package:get/get.dart';

import 'app_routes.dart';
import '../bindings/item_binding.dart';
import '../controllers/settings_controller.dart';

import '../pages/home_page.dart';
import '../pages/list_item_page.dart';
import '../pages/detail_item_page.dart';
import '../pages/settings_page.dart';

class AppPages {
  static final pages = [
    // Halaman Home
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      transition: Transition.fadeIn,
    ),

    // Halaman List Item
    GetPage(
      name: AppRoutes.listItem,
      page: () => const ListItemPage(),
      binding: ItemBinding(),
      transition: Transition.rightToLeft,
    ),

    // Halaman Detail Item
    GetPage(
      name: AppRoutes.detailItem,
      page: () => const DetailItemPage(),
      transition: Transition.fadeIn,
    ),

    // Halaman Pengaturan
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SettingsController>(
          () => SettingsController(),
        );
      }),
      transition: Transition.leftToRight,
    ),
  ];
}
