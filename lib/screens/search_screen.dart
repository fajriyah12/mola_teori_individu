import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});
  static const route = '/search';

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> recommendations = [
      {
        'name': 'Hada Labo Gokujyun Lotion',
        'price': 'Rp120.000',
      },
      {
        'name': 'Some By Mi AHA BHA PHA Toner',
        'price': 'Rp150.000',
      },
      {
        'name': 'The Ordinary Niacinamide 10% + Zinc 1%',
        'price': 'Rp180.000',
      },
      {
        'name': 'Nature Republic Aloe Vera Gel',
        'price': 'Rp95.000',
      },
      {
        'name': 'CeraVe Hydrating Cleanser',
        'price': 'Rp200.000',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 251, 143, 179),
        title: const Text(
          '🔍 Search Skincare',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Cari produk skincare favoritmu di sini 💕',
              style: TextStyle(
                color: Colors.pinkAccent,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // 🔍 Search bar (dummy)
            TextField(
              decoration: InputDecoration(
                hintText: 'Masukkan nama produk...',
                prefixIcon: const Icon(Icons.search, color: Colors.pinkAccent),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // 🌸 Judul rekomendasi
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '✨ Rekomendasi Skincare Untukmu ✨',
                style: TextStyle(
                  color: Colors.pinkAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
            const SizedBox(height: 14),

            // 🔹 Daftar rekomendasi produk (tanpa gambar)
            Expanded(
              child: ListView.builder(
                itemCount: recommendations.length,
                itemBuilder: (context, index) {
                  final product = recommendations[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      title: Text(
                        '🧴 ${product['name']}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Colors.black87,
                        ),
                      ),
                      subtitle: Text(
                        product['price'],
                        style: const TextStyle(
                          color: Colors.pinkAccent,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.favorite_border,
                        color: Colors.pinkAccent,
                      ),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content:
                                Text('Kamu memilih ${product['name']} 💖'),
                            backgroundColor:
                                const Color.fromARGB(255, 251, 143, 179),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
