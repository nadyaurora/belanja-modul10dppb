import 'package:flutter/material.dart';
import '../models/item.dart';

class ItemPage extends StatelessWidget {
  const ItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Item item = ModalRoute.of(context)!.settings.arguments as Item;

    return Scaffold(
      appBar: AppBar(
        title: Text(item.name),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            // FOTO PRODUK
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  item.image,
                  height: 200,
                ),
              ),
            ),
            const SizedBox(height: 20),

            Text(
              item.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            Text(
              "Harga: Rp ${item.price}",
              style: const TextStyle(color: Colors.teal, fontSize: 20),
            ),

            Text(
              "Rating: ⭐ ${item.rating}",
              style: const TextStyle(fontSize: 16),
            ),

            Text(
              "Stok Tersedia: ${item.stock}",
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),
            const Text(
              "Deskripsi Barang:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text(
              "Produk berkualitas tinggi, cocok untuk kebutuhan harian.",
            ),

            const Spacer(),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                child: const Text("Kembali"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
