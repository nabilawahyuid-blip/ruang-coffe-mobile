import 'package:flutter/material.dart';

class DetailPoinPage extends StatelessWidget {
  const DetailPoinPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Poin'),
        backgroundColor: Colors.green.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Cara Mendapatkan Poin',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '1. Dapatkan poin untuk setiap transaksi melalui aplikasi Fore.',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '2. Transaksi berlaku untuk pembelian makanan dan minuman tertentu.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              'Cara Menggunakan Poin',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '1. Tukarkan poinmu untuk mendapatkan produk gratis atau diskon.',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '2. Gunakan poin sesuai jumlah minimum yang diperlukan.',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}