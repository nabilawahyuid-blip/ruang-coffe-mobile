import 'package:flutter/material.dart';

class VoucherScreen extends StatelessWidget {
  final List<Map<String, String>> vouchers = [
    {
      "title": "Pasti Diskon IDR 20K, Tiap Beli RuangCoffee Deli & Menu Lainnya",
      "minBelanja": "Min. Belanja 2 Items",
      "berlakuHingga": "21 Nov 2024",
      "minTransaksi": "-",
    },
    {
      "title": "Treats RuangCoffeeEveryday! Diskon 5% Maks. IDR 10K Min. Belanja IDR 49K",
      "minBelanja": "Min. Belanja IDR 49K",
      "berlakuHingga": "30 Nov 2024",
      "minTransaksi": "Rp 49.000",
    },
    {
      "title": "Treats RuangCoffeeEveryday! Diskon 10% Maks. IDR 15K Min. Belanja IDR 64K",
      "minBelanja": "Min. Belanja IDR 64K",
      "berlakuHingga": "30 Nov 2024",
      "minTransaksi": "Rp 64.000",
    },
    {
      "title": "Treats RuangCoffeeEveryday! Diskon 20% Maks. IDR 50K Min. Belanja IDR 99K",
      "minBelanja": "Min. Belanja IDR 99K",
      "berlakuHingga": "30 Nov 2024",
      "minTransaksi": "Rp 99.000",
    },
    {
      "title": "RuangCoffeeveryone 1L! Diskon 15%",
      "minBelanja": "Min. Belanja 1 RuangCoffeeveryone 1L",
      "berlakuHingga": "30 Nov 2024",
      "minTransaksi": "-",
    },
    {
      "title": "New User - Diskon 50% hingga IDR 35K",
      "minBelanja": "Tanpa Min. Belanja",
      "berlakuHingga": "15 Des 2024",
      "minTransaksi": "-",
    },
    {
      "title": "RuangCoffeeXclusive - Diskon 20% Maks. IDR 20K Min. Belanja IDR 54K",
      "minBelanja": "Min. Belanja IDR 54K",
      "berlakuHingga": "31 Des 2025",
      "minTransaksi": "Rp 54.000",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Voucher', style: TextStyle(color: Colors.green)),
        backgroundColor: Colors.white,
        elevation: 1,
        actions: [
          IconButton(
            icon: Icon(Icons.qr_code_scanner, color: Colors.green),
            onPressed: () {
              // QR Code scanner functionality
            },
          ),
        ],
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Promo code section
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.green.shade50,
            child: Row(
              children: [
                Icon(Icons.card_giftcard, color: Colors.green),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Punya kode promo? Masukkan di sini',
                    style: TextStyle(color: Colors.green),
                  ),
                ),
              ],
            ),
          ),
          // Voucher type selection
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChoiceChip(
                  label: Text('Voucher Belanja'),
                  selected: true,
                  onSelected: (_) {},
                  selectedColor: Colors.green,
                  labelStyle: TextStyle(color: Colors.white),
                ),
                SizedBox(width: 16),
                ChoiceChip(
                  label: Text('Voucher Delivery'),
                  selected: false,
                  onSelected: (_) {
                    Navigator.pushNamed(context, '/voucher_delivery');
                  },
                ),
              ],
            ),
          ),
          // Voucher list
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: vouchers.length,
              itemBuilder: (context, index) {
                final voucher = vouchers[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  margin: EdgeInsets.symmetric(vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          voucher["title"] ?? '',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 8),
                        Text(voucher["minBelanja"] ?? ''),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Berlaku hingga',
                                  style: TextStyle(color: Colors.grey),
                                ),
                                Text(voucher["berlakuHingga"] ?? ''),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'Min Transaksi',
                                  style: TextStyle(color: Colors.grey),
                                ),
                                Text(voucher["minTransaksi"] ?? '-'),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                            onPressed: () {
                              // Add functionality for using the voucher
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                            ),
                            child: Text('Pakai'),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
