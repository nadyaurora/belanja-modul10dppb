import 'package:flutter/material.dart';
import '../models/item.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Item> items = [
    Item(
      name: "Gula Pasir",
      price: 12000,
      image: "assets/images/gula.jpg",
      stock: 20,
      rating: 4.6,
    ),
    Item(
      name: "Minyak Goreng",
      price: 15000,
      image: "assets/images/minyak.jpg",
      stock: 15,
      rating: 4.8,
    ),
    Item(
      name: "Sabun Mandi",
      price: 8000,
      image: "assets/images/sabun.jpg",
      stock: 32,
      rating: 4.4,
    ),
    Item(
      name: "Mie Instan",
      price: 3000,
      image: "assets/images/mie.jpg",
      stock: 50,
      rating: 4.9,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Belanja"),
        backgroundColor: Colors.teal,
      ),

      // FOOTER NAMA & NIM
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        color: Colors.teal.shade100,
        child: const Text(
          "Nadya Aurora Nurafiva• 707012400081",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),

      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,  
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.68,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                '/item',
                arguments: item,
              );
            },
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 3,
              child: Column(
                children: [
                  // FOTO PRODUK
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    child: Image.asset(
                      item.image,
                      height: 120,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // NAMA
                  Text(
                    item.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),

                  // HARGA
                  Text(
                    "Rp ${item.price}",
                    style: const TextStyle(color: Colors.teal, fontSize: 14),
                  ),

                  // RATING
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                  Icon(Icons.star, color: Colors.orange, size: 18),
                      Text("${item.rating}"),
                    ],
                  ),

                  // STOK
                  Text(
                    "Stok: ${item.stock}",
                    style: const TextStyle(fontSize: 12),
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
