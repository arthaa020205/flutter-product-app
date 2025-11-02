import 'package:flutter/material.dart';
import 'product_list_screen.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  // Fungsi untuk memilih ikon berdasarkan nama kategori
  IconData getIcon(String key) {
    switch (key) {
      case 'phone':
        return Icons.phone_android;
      case 'laptop':
        return Icons.laptop_mac;
      case 'tv':
        return Icons.tv;
      default:
        return Icons.devices_other;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Daftar kategori beserta kunci ikonnya
    final List<Map<String, String>> categories = [
      {'icon': 'phone', 'label': 'Handphone'},
      {'icon': 'laptop', 'label': 'Laptop'},
      {'icon': 'tv', 'label': 'Television'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kategori Produk'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return GestureDetector(
            onTap: () {
              // Arahkan ke halaman daftar produk sesuai kategori
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductListScreen(
                    category: category['label']!,
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(2, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    getIcon(category['icon']!),
                    size: 60,
                    color: Colors.blueAccent,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    category['label']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
