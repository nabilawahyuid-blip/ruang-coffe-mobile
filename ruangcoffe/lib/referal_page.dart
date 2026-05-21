import 'package:flutter/material.dart';

class ReferalPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bagikan Kode Referralmu"),
        backgroundColor: Color(0xFF00704A), // Hijau Starbucks
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Voucher Referral 50%",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF00704A),
              ),
            ),
            SizedBox(height: 12),
            Text(
              "Untuk setiap teman yang mendaftar dan transaksi pertama dengan kode referralmu.",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            SizedBox(height: 30),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(),
                  ),
                );
              },
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                color: Color(0xFF00704A),
                child: Padding(
                  padding: const EdgeInsets.all(22.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Kode Referral Anda",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white70,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "FORE50OFF",
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                // Aksi untuk membagikan kode referral
              },
              icon: Icon(Icons.share),
              label: Text("Bagikan Kode Referralmu"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF00704A),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                elevation: 5,
                shadowColor: Colors.black.withOpacity(0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Voucher Referral"),
        backgroundColor: Color(0xFF00704A),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Detail Voucher",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF00704A),
              ),
            ),
            SizedBox(height: 12),
            Text(
              "Kode Referral: FORE50OFF",
              style: TextStyle(fontSize: 20, color: Colors.black87),
            ),
            SizedBox(height: 30),
            Text(
              "Syarat dan Ketentuan:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              "- Hanya berlaku untuk pelanggan baru.\n"
              "- Masa berlaku voucher adalah 30 hari.\n"
              "- Tidak dapat digabungkan dengan promo lain.",
              style: TextStyle(fontSize: 18, color: Colors.black54),
            ),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                // Aksi untuk membagikan kode referral
              },
              icon: Icon(Icons.share),
              label: Text("Bagikan Kode Referral"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF00704A),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                elevation: 5,
                shadowColor: Colors.black.withOpacity(0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
