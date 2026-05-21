import 'package:flutter/material.dart';

class PusatBantuanPage extends StatefulWidget {
  const PusatBantuanPage({Key? key}) : super(key: key);

  @override
  State<PusatBantuanPage> createState() => _PusatBantuanPageState();
}

class _PusatBantuanPageState extends State<PusatBantuanPage> {
  final List<Map<String, dynamic>> faq = [
    {
      'question': 'Transaksi saya tidak diproses',
      'answer': 'Pastikan metode pembayaran Anda sudah benar dan saldo mencukupi.',
      'isExpanded': false,
    },
    {
      'question': 'Pick Up - Saya belum mengambil produk, namun status sudah selesai',
      'answer': 'Hubungi layanan pelanggan RuangCoffee untuk bantuan lebih lanjut.',
      'isExpanded': false,
    },
    {
      'question': 'Pesanan yang diterima tidak lengkap/sesuai',
      'answer': 'Silakan kirim laporan melalui aplikasi RuangCoffee dengan foto pesanan.',
      'isExpanded': false,
    },
    {
      'question': 'Delivery - Saya tidak menerima pesanan sama sekali',
      'answer': 'Cek status pengiriman dan hubungi pengemudi jika memungkinkan.',
      'isExpanded': false,
    },
    {
      'question': 'Kualitas rasa minuman/makanan saya berbeda dari biasanya',
      'answer': 'Silakan laporkan keluhan Anda melalui formulir keluhan di aplikasi RuangCoffee.',
      'isExpanded': false,
    },
    {
      'question': 'Bagaimana cara membayar di aplikasi RuangCoffee?',
      'answer': 'Anda dapat membayar melalui berbagai metode pembayaran seperti e-wallet atau kartu kredit.',
      'isExpanded': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pusat Bantuan',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const Text(
              'Butuh Bantuan\nANAKPAKLURAH?',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 16),
            const Divider(color: Colors.green, thickness: 1),
            const SizedBox(height: 16),
            ...faq.map((item) => ExpansionTile(
                  title: Text(
                    item['question'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        item['answer'],
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                  onExpansionChanged: (isExpanded) {
                    setState(() {
                      item['isExpanded'] = isExpanded;
                    });
                  },
                  initiallyExpanded: item['isExpanded'],
                )),
          ],
        ),
      ),
    );
  }
}