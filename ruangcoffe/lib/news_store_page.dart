import 'package:flutter/material.dart';
import 'news_detail_page.dart'; // Import untuk halaman detail berita

class NewsStorePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Berita Toko"),
        backgroundColor: Color(0xFF00704A), // Hijau Starbucks
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Header
            Text(
              "Pembaruan Terkini",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF00704A),
              ),
            ),
            SizedBox(height: 15),

            // News Cards Section
            Expanded(
              child: ListView(
                children: [
                  _buildNewsCard(
                    context,
                    "Pembukaan Toko Baru",
                    "Kami membuka toko baru di daerahmu! Cek lokasi-lokasi baru kami.",
                    'assets/images/r.png', // Ganti dengan path gambar yang sesuai
                  ),
                  SizedBox(height: 20),
                  _buildNewsCard(
                    context,
                    "Promosi Musiman",
                    "Jangan lewatkan promosi musiman kami. Hanya untuk waktu terbatas!",
                    'assets/images/2.png', // Ganti dengan path gambar yang sesuai
                  ),
                  SizedBox(height: 20),
                  _buildNewsCard(
                    context,
                    "Keuntungan Anggota Eksklusif",
                    "Jadilah anggota dan nikmati penawaran serta diskon eksklusif.",
                    'assets/images/1.png', // Ganti dengan path gambar yang sesuai
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Method untuk membangun card berita
  Widget _buildNewsCard(BuildContext context, String title, String description, String imagePath) {
    return GestureDetector(
      onTap: () {
        // Arahkan ke halaman detail berita
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => NewsDetailPage(title: title, description: description, imagePath: imagePath),
          ),
        );
      },
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        color: Colors.white,
        shadowColor: Colors.black.withOpacity(0.1),
        child: Column(
          children: [
            // Bagian gambar dari card berita
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
              ),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                width: double.infinity,
                height: 180,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    description,
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "Baca Selengkapnya",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF00704A),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: Color(0xFF00704A),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
