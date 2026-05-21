import 'package:flutter/material.dart';

class PanduanLayananPage extends StatelessWidget {
  const PanduanLayananPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Panduan Layanan',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.black),
            onPressed: () {
              // Tambahkan logika refresh jika diperlukan
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: ListView(
          children: [
            const SizedBox(height: 16),
            const Text(
              'SYARAT & KETENTUAN',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Berlaku sejak tanggal 1 Juli 2024',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Pengantar',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Selamat datang di RuangCoffee.\n\n'
              'Syarat & ketentuan yang ditetapkan di bawah ini mengatur pemakaian jasa yang ditawarkan oleh PT. Ruang Kopi Indonesia terkait penggunaan layanan aplikasi RuangCoffee. Pengguna disarankan membaca dengan saksama karena dapat berdampak kepada hak dan kewajiban Pengguna di bawah hukum.\n\n'
              'Dengan mendaftar dan/atau menggunakan aplikasi RuangCoffee, maka pengguna dianggap telah membaca, mengerti, memahami dan menyetujui semua isi dalam Syarat & Ketentuan. Syarat & Ketentuan ini merupakan bentuk kesepakatan yang dituangkan dalam sebuah perjanjian yang sah antara Pengguna dan PT. Ruang Kopi Indonesia. Jika pengguna tidak menyetujui salah satu, sebagian, atau seluruh isi Syarat & Ketentuan, maka pengguna tidak diperkenankan menggunakan layanan di aplikasi RuangCoffee.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.black87,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Akun, Wallet, Password dan Keamanan',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '1. Pengguna dengan ini menyatakan bahwa pengguna adalah orang yang cakap dan mampu untuk mengikatkan dirinya dalam sebuah perjanjian yang sah menurut hukum.\n\n'
              '2. RuangCoffee tidak memungut biaya pendaftaran kepada Pengguna.\n\n'
              '3. Pengguna yang telah mendaftar berhak bertindak sebagai Pembeli.\n\n'
              '4. Pendaftaran menggunakan Nomor Handphone dan Email beserta OTP yang akan dikirimkan ke nomor handphone yang terdaftar.\n\n'
              '5. Data berupa Ulang Tahun dan Jenis Kelamin tidak diwajibkan dan hanya akan digunakan untuk kegiatan promosi internal.\n\n'
              '6. RuangCoffee tanpa pemberitahuan terlebih dahulu kepada Pengguna, memiliki kewenangan untuk:',
              style: TextStyle(
                fontSize: 14,
                color: Colors.black87,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}