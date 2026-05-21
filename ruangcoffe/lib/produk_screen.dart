import 'package:flutter/material.dart';
import 'detail_product.dart'; // Import DetailProduct screen

class ProdukScreen extends StatefulWidget {
  @override
  _ProdukScreenState createState() => _ProdukScreenState();
}

class _ProdukScreenState extends State<ProdukScreen> {
  String selectedLocation = 'Cilandak Town Square';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF036635), // Starbucks Green
        elevation: 5,
        title: GestureDetector(
          onTap: () {
            showModalBottomSheet(
              context: context,
              builder: (context) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      title: Text('Cilandak Town Square'),
                      onTap: () {
                        setState(() {
                          selectedLocation = 'Cilandak Town Square';
                        });
                        Navigator.pop(context);
                      },
                    ),
                    ListTile(
                      title: Text('Another Location'),
                      onTap: () {
                        setState(() {
                          selectedLocation = 'Another Location';
                        });
                        Navigator.pop(context);
                      },
                    ),
                  ],
                );
              },
            );
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                selectedLocation,
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              Icon(Icons.arrow_drop_down, color: Colors.white),
            ],
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Discount & Cashback section
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                'Diskon & Cashback',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 236, 241, 239)),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _buildDiscountCard('Debit\n50%\nLine Bank', 'Klaim'),
                  SizedBox(width: 8),
                  _buildDiscountCard('Ongkir\n7.000\nGExpress', 'Klaim'),
                  SizedBox(width: 8),
                  _buildDiscountCard('Ongkir\n15.000\nKopi Express', 'Klaim'),
                  SizedBox(width: 8),
                  _buildDiscountCard('Cashback\n20%\nPay Later', 'Klaim'),
                  SizedBox(width: 8),
                  _buildDiscountCard('Diskon\n10%\nCredit Card', 'Klaim'),
                  SizedBox(width: 8),
                  _buildDiscountCard('Diskon\n15%\nE-Wallet', 'Klaim'),
                  SizedBox(width: 8),
                  _buildDiscountCard('Promo\nFree Ongkir\nAll Users', 'Klaim'),
                ],
              ),
            ),
            // Promo & Combo section
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                'Promo & Combo',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF036635)),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _buildPromoCard('Free Upsize Large', 'Rp 15.000', '36.000', 'Promo'),
                  SizedBox(width: 8),
                  _buildPromoCard('Buy 2 Get 1', 'Rp 38.000', '69.000', 'Promo'),
                  SizedBox(width: 8),
                  _buildPromoCard('Buy 2 Get 1', 'Rp 34.000', '54.000', 'Promo'),
                ],
              ),
            ),
            // New Products section
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                'Baru!',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF036635)),
              ),
            ),
            GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.0,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                return _buildProductCard();
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF036635),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.white), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.card_giftcard, color: Colors.white), label: 'Voucher'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt, color: Colors.white), label: 'Pesanan'),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle, color: Colors.white), label: 'Akun'),
        ],
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
      ),
    );
  }

  Widget _buildDiscountCard(String title, String buttonText) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 5,
      child: Container(
        padding: EdgeInsets.all(16),
        width: 140,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              child: Text(buttonText),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF036635), // Changed 'primary' to 'backgroundColor'
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoCard(String title, String price, String originalPrice, String badgeText) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 5,
      child: Container(
        width: 140,
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                color: Colors.red,
                child: Text(
                  badgeText,
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),
            ),
            Image.asset(
              'assets/images/6.png',
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              originalPrice,
              style: TextStyle(
                decoration: TextDecoration.lineThrough,
                color: Colors.grey,
              ),
            ),
            Text(
              price,
              style: TextStyle(fontSize: 16, color: Color(0xFF036635), fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 5,
      child: GestureDetector(
        onTap: () {
          // Navigate to DetailProduct screen when tapped
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetailProduct()),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset(
                  'assets/images/9.png',
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    color: Colors.red,
                    child: Text(
                      'Baru!',
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Dreamy Choco Orange',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text('Rp 19.000', style: TextStyle(fontSize: 16, color: Color(0xFF036635))),
            ),
          ],
        ),
      ),
    );
  }
}
