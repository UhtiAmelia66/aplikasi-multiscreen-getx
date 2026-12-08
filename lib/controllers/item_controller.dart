
import 'package:get/get.dart';
import '../models/item_model.dart';

class ItemController extends GetxController {
  final List<ItemModel> items = [
    ItemModel(
      nama: 'Laptop',
      deskripsi: 'Laptop digunakan untuk mengerjakan tugas, '
          'belajar pemrograman, dan aktivitas perkuliahan.',
    ),
    ItemModel(
      nama: 'Smartphone',
      deskripsi: 'Smartphone digunakan untuk komunikasi, '
          'mengakses informasi, dan kebutuhan sehari-hari.',
    ),
    ItemModel(
      nama: 'Buku',
      deskripsi: 'Buku digunakan sebagai media pembelajaran '
          'untuk menambah pengetahuan dan wawasan.',
    ),
    ItemModel(
      nama: 'Headphone',
      deskripsi: 'Headphone digunakan untuk mendengarkan '
          'musik dan mengikuti pertemuan online.',
    ),
    ItemModel(
      nama: 'Keyboard',
      deskripsi: 'Keyboard digunakan sebagai perangkat input '
          'untuk mengetik pada komputer.',
    ),
  ];
}
