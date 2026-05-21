import 'package:flutter/material.dart';
import 'account_screen.dart'; // Import AccountScreen
import 'select_outlet.dart'; // Import SelectOutletScreen
import 'voucher_screen.dart'; // Import VoucherScreen
import 'order_history_screen.dart'; // Import OrderHistoryScreen
import 'referal_page.dart'; // Import ReferalPage
import 'news_store_page.dart'; // Import NewsStorePage
import 'poin_page.dart'; // Import PoinPage

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0; // Index untuk melacak tab aktif
  final List<Widget> _screens = [
    HomeContent(), // Konten Home
    VoucherScreen(), // Konten Voucher
    OrderHistoryScreen(), // Konten Pesanan
    AccountScreen(), // Konten Akun
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.grey[200], // Set the background color to light grey
        child: _screens[_currentIndex], // Ganti konten berdasarkan tab aktif
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index; // Perbarui index tab aktif
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.card_giftcard), label: 'Voucher'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt), label: 'Pesanan'),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: 'Akun'),
        ],
        selectedItemColor: Colors.green,
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // Ad Banner
        SizedBox(
          height: 200,
          child: PageView(
            children: [
              Image.asset('assets/images/1.png', fit: BoxFit.cover),
              Image.asset('assets/images/2.png', fit: BoxFit.cover),
              Image.asset('assets/images/3.png', fit: BoxFit.cover),
            ],
          ),
        ),
        // Points and Message Section
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PoinPage()), // Navigate to PoinPage when card is tapped
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 8, spreadRadius: 2),
                ],
              ),
              padding: EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.green),
                      SizedBox(width: 8),
                      Text("5 Point", style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Text("Tukarkan poinmu dengan hadiah menarik"),
                ],
              ),
            ),
          ),
        ),
        // Order Options
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildOrderOption(context, 'assets/images/order.png', "Order", "Cari store dan pilih pesananmu"),
              SizedBox(width: 16),
              _buildOrderOption(context, 'assets/images/promo.png', "Promo", "Pilih promo terbaikmu dan pakailah"),
            ],
          ),
        ),
        // "Yang Menarik di RuangCoffee" Section
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Yang Menarik di RuangCoffee", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildFeatureOption(context, 'assets/images/reward.png', "Reward", "Bagikan kode referral, dapatkan hadiah"),
                  SizedBox(width: 16),
                  _buildFeatureOption(context, 'assets/images/news_store.png', "News Store", "Berlangganan, dapat banyak keuntungan"),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOrderOption(BuildContext context, String imagePath, String title, String subtitle) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (title == "Promo") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => VoucherScreen()), // Navigate to VoucherScreen
            );
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SelectOutlet()), // Navigate to SelectOutlet
            );
          }
        },
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(
              colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)], // Hijau terang khas RuangCoffee
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                spreadRadius: 2,
                offset: Offset(0, 4), // Bayangan ke bawah
              ),
            ],
          ),
          child: Column(
            children: [
              Image.asset(imagePath, height: 40, width: 40), // Gambar sebagai ikon
              SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              SizedBox(height: 4),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureOption(BuildContext context, String imagePath, String title, String subtitle) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (title == "News Store") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => NewsStorePage()), // Navigate to NewsStorePage
            );
          } else if (title == "Reward") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ReferalPage()), // Navigate to ReferalPage when "Reward" card is tapped
            );
          }
        },
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(
              colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)], // Hijau terang khas RuangCoffee
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                spreadRadius: 2,
                offset: Offset(0, 4), // Bayangan ke bawah
              ),
            ],
          ),
          child: Column(
            children: [
              Image.asset(imagePath, height: 40, width: 40), // Gambar sebagai ikon
              SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              SizedBox(height: 4),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
