import 'package:flutter/material.dart';
import 'search_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  static const route = '/dashboard';
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const DashboardContent(), // halaman utama
    const SearchScreen(),     // halaman search
    const ProfileScreen(),    // halaman profile
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: Colors.white,
        selectedItemColor: const Color.fromARGB(255, 224, 83, 130),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// === ISI HALAMAN DASHBOARD ===
class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> products = [
      {
        'name': 'La Roche-Posay Moisturizer',
        'price': 'Rp250.000',
        'image': 'assets/images/moisturizer.jpg',
        'review':
            'Ringan 🌬️, cepat meresap ⚡, dan lembut 🧴 di kulit. Cocok untuk semua jenis kulit 👩‍🦰👩‍🦱 dan membantu menenangkan kemerahan 🌿.',
        'rating': 4.9,
      },
      {
        'name': 'Younju Rice Toner',
        'price': 'Rp180.000',
        'image': 'assets/images/toner.jpg',
        'review':
            'Toner berbahan dasar beras ini ringan 🌬️ dan menenangkan kulit 🌿. Membantu mengurangi kemerahan ❤️ dan membuat kulit cerah ✨.',
        'rating': 4.8,
      },
      {
        'name': 'COSRX Snail 96 Mucin Power Essence',
        'price': 'Rp350.000',
        'image': 'assets/images/snail.jpg',
        'review':
            'Essence ini kaya akan lendir siput 96% 🐌, membantu regenerasi kulit ✨ dan melembapkan 💧.',
        'rating': 4.7,
      },
      {
        'name': 'SKIN1004 Brightening Serum',
        'price': 'Rp270.000',
        'image': 'assets/images/serum.jpg',
        'review':
            'Serum ini membantu mencerahkan kulit dan menyamarkan noda hitam 🌿.',
        'rating': 4.75,
      },
      {
        'name': 'Innisfree Green Tea Cleanser',
        'price': 'Rp160.000',
        'image': 'assets/images/innes.jpg',
        'review':
            'Pembersih wajah lembut 🌿 dengan ekstrak teh hijau 🍃, menjaga kelembapan kulit 💧.',
        'rating': 4.6,
      },
      {
        'name': 'Laneige Water Sleeping Mask',
        'price': 'Rp300.000',
        'image': 'assets/images/laneige.jpg',
        'review':
            'Sleeping mask yang melembapkan 💧 dan menyegarkan kulit saat tidur 🌙.',
        'rating': 4.85,
      },
    ];

    void showReview(BuildContext context, Map<String, dynamic> product) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            product['name'],
            style: const TextStyle(
              color: Color.fromARGB(255, 225, 148, 174),
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(product['image'], height: 120),
              const SizedBox(height: 10),
              Text(product['review'], textAlign: TextAlign.center),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  5,
                  (i) => Icon(
                    i < product['rating'].round()
                        ? Icons.star
                        : Icons.star_border,
                    color: Colors.amber,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Text('Rating: ${product['rating'].toStringAsFixed(1)} ⭐'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Tutup',
                style: TextStyle(color: Color.fromARGB(255, 224, 83, 130)),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 251, 143, 179),
        title: const Text(
          '✨ Bloomea Skincare Review ✨',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return GestureDetector(
              onTap: () => showReview(context, product),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: Image.asset(
                        product['image'],
                        height: 120,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        children: [
                          Text(
                            product['name'],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            product['price'],
                            style: const TextStyle(
                              color: Colors.pinkAccent,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
