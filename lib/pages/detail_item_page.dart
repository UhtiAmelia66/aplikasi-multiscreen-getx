
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailItemPage extends StatelessWidget {
  const DetailItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments =
        Get.arguments as Map<String, dynamic>?;

    final nama = arguments?['nama'] ?? 'Tidak diketahui';
    final deskripsi =
        arguments?['deskripsi'] ?? 'Tidak ada deskripsi';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Item'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 45,
                backgroundColor: Colors.pink.shade100,
                child: const Icon(
                  Icons.inventory_2,
                  size: 45,
                  color: Colors.pink,
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Nama Item',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              nama.toString(),
              style: const TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 25),

            const Text(
              'Deskripsi Item',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              deskripsi.toString(),
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.back(),
                child: const Text('Kembali'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
