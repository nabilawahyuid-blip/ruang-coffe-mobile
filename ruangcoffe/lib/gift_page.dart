import 'package:flutter/material.dart';

class GiftPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Fore Gift"),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: [
          // Header Section
          _buildHeaderSection(),
          
          // Gift Items
          _buildGiftItem(
            context,
            imageUrl: 'assets/images/gift1.png', // Ganti dengan path gambar sesuai
            title: 'Hadiah 1',
            description: 'Rayakan momen spesial dengan hadiah pertama ini. Hadiah ini bisa didapatkan dengan menukarkan 50 poin.',
            pointsRequired: 50,
          ),
          _buildGiftItem(
            context,
            imageUrl: 'assets/images/gift2.png', // Ganti dengan path gambar sesuai
            title: 'Hadiah 2',
            description: 'Hadiah kedua yang cocok untuk setiap momen spesialmu. Tukarkan dengan 100 poin untuk mendapatkan hadiah ini!',
            pointsRequired: 100,
          ),
          _buildGiftItem(
            context,
            imageUrl: 'assets/images/gift3.png', // Ganti dengan path gambar sesuai
            title: 'Hadiah 3',
            description: 'Dapatkan hadiah spesial dengan 200 poin. Jangan lewatkan kesempatan ini!',
            pointsRequired: 200,
          ),

          // Additional Information Section
          _buildAdditionalInfoSection(),
        ],
      ),
    );
  }

  // Header Section (Title and Brief Description)
  Widget _buildHeaderSection() {
    return Container(
      margin: EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Rayakan Momen Spesial dengan Fore Gift!',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Tukarkan poinmu dengan berbagai hadiah menarik hanya di Fore!',
            style: TextStyle(fontSize: 16, color: Colors.grey[700]),
          ),
          SizedBox(height: 16),
        ],
      ),
    );
  }

  // Gift Item (Image, Title, Description, and Points)
  Widget _buildGiftItem(BuildContext context, {required String imageUrl, required String title, required String description, required int pointsRequired}) {
    return Card(
      margin: EdgeInsets.only(bottom: 16.0),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Gift Image
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                imageUrl,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 16),
            // Gift Info (Title, Description, and Points)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    description,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Poin yang dibutuhkan: $pointsRequired Poin',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.green),
                  ),
                ],
              ),
            ),
            // Redeem Button
            ElevatedButton(
              onPressed: () {
                // Logic to redeem the gift
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text('Tukar Hadiah'),
                      content: Text('Apakah kamu yakin ingin menukarkan hadiah ini dengan $pointsRequired poin?'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text('Batal'),
                        ),
                        TextButton(
                          onPressed: () {
                            // Logic for redeeming
                            Navigator.of(context).pop();
                          },
                          child: Text('Tukarkan'),
                        ),
                      ],
                    );
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green, // Ganti primary menjadi backgroundColor
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: Text('Tukarkan', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  // Additional Information Section
  Widget _buildAdditionalInfoSection() {
    return Container(
      margin: EdgeInsets.only(top: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Syarat & Ketentuan',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            '1. Hadiah hanya dapat ditukarkan dengan poin yang valid.\n'
            '2. Poin yang digunakan tidak dapat dikembalikan.\n'
            '3. Hadiah akan dikirimkan sesuai dengan alamat yang terdaftar.',
            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
          ),
          SizedBox(height: 16),
          Text(
            'Cek Hadiah Tersedia Lainnya!',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Jangan lewatkan kesempatan untuk menukarkan poinmu dengan berbagai hadiah menarik yang hanya tersedia di Fore.',
            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
          ),
        ],
      ),
    );
  }
}
