import 'package:flutter/material.dart';
import 'voucher_screen.dart'; // Pastikan sudah mengimpor VoucherScreen

class VoucherDeliveryScreen extends StatefulWidget {
  @override
  _VoucherDeliveryScreenState createState() => _VoucherDeliveryScreenState();
}

class _VoucherDeliveryScreenState extends State<VoucherDeliveryScreen> {
  // List of delivery vouchers
  final List<Map<String, String>> deliveryVouchers = [
    {
      "title": "Gratis Ongkir hingga IDR 10K",
      "minBelanja": "Min. Belanja IDR 30K",
      "berlakuHingga": "21 Nov 2024",
      "minTransaksi": "Rp 30.000",
    },
    {
      "title": "Diskon Ongkir 50% Maks. IDR 15K",
      "minBelanja": "Min. Belanja IDR 50K",
      "berlakuHingga": "30 Nov 2024",
      "minTransaksi": "Rp 50.000",
    },
    {
      "title": "Promo Ongkir - Diskon IDR 20K",
      "minBelanja": "Min. Belanja IDR 70K",
      "berlakuHingga": "30 Nov 2024",
      "minTransaksi": "Rp 70.000",
    },
    {
      "title": "Ongkir Gratis untuk Pemesanan Pertama",
      "minBelanja": "Tanpa Min. Belanja",
      "berlakuHingga": "31 Des 2024",
      "minTransaksi": "-",
    },
  ];

  bool isVoucherBelanja = false; // default to false for Voucher Delivery

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Voucher Delivery', style: TextStyle(color: Colors.green)),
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
                  selected: isVoucherBelanja,
                  onSelected: (_) {
                    setState(() {
                      isVoucherBelanja = true;
                    });
                    // Navigate to VoucherScreen when selected
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => VoucherScreen()), // Navigate to VoucherScreen
                    );
                  },
                  selectedColor: Colors.green,
                  labelStyle: TextStyle(color: Colors.white),
                ),
                SizedBox(width: 16),
                ChoiceChip(
                  label: Text('Voucher Delivery'),
                  selected: !isVoucherBelanja,
                  onSelected: (_) {
                    setState(() {
                      isVoucherBelanja = false;
                    });
                  },
                ),
              ],
            ),
          ),
          // Display the appropriate voucher list based on selected type
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: deliveryVouchers.length,
              itemBuilder: (context, index) {
                final voucher = deliveryVouchers[index];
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
