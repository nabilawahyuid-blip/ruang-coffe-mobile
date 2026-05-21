import 'package:flutter/material.dart';

class ProdukDetailPage extends StatelessWidget {
  const ProdukDetailPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buttercream Latte'),
        backgroundColor: Colors.green.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                'assets/images/6.png', // Ganti dengan path gambar
                height: 150,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              '36 Poin',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Tukarkan poinmu untuk mendapatkan Buttercream Latte gratis.',
              style: TextStyle(fontSize: 16),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                // Tambahkan logika untuk tukar poin
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Tukarkan 36 Poin'),
            ),
          ],
        ),
      ),
    );
  }
}