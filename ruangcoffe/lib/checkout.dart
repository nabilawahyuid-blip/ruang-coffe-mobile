import 'package:flutter/material.dart';

class CheckoutScreen extends StatefulWidget {
  @override
  _CheckoutScreenState createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String selectedAddress = 'Rumah';
  String selectedPaymentMethod = 'Credit Card';

  final Color starbucksGreen = Color(0xFF036635);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: starbucksGreen,
        title: Text('Checkout'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pengiriman ke',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            buildAddressOption('Rumah', '(875) 876-785\nSadia Villa, Habiganj'),
            buildAddressOption('Kantor', '(217) 555-0113\n6391 Elgin St, Habiganj'),
            SizedBox(height: 20),
            Text(
              'Metode Pembayaran',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            buildPaymentOption('Credit Card', Icons.credit_card),
            buildPaymentOption('Paypal', Icons.account_balance_wallet),
            buildPaymentOption('Google Pay', Icons.payment),
            buildPaymentOption('Apple Pay', Icons.phone_iphone),
            SizedBox(height: 20),
            Divider(thickness: 1, color: Colors.grey),
            SizedBox(height: 10),
            buildTotalSummary(),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: starbucksGreen, // Use backgroundColor instead of primary
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                // Handle place order action
              },
              child: Text(
                'Pesan Sekarang',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildAddressOption(String title, String details) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedAddress = title;
        });
      },
      child: Container(
        padding: EdgeInsets.all(12),
        margin: EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selectedAddress == title ? starbucksGreen : Colors.grey.shade300,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  selectedAddress == title ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                  color: starbucksGreen,
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Text(details, style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            Icon(Icons.edit, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget buildPaymentOption(String method, IconData icon) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPaymentMethod = method;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey),
            SizedBox(width: 10),
            Text(
              method,
              style: TextStyle(fontSize: 16),
            ),
            Spacer(),
            Icon(
              selectedPaymentMethod == method ? Icons.radio_button_checked : Icons.radio_button_unchecked,
              color: starbucksGreen,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTotalSummary() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Subtotal', style: TextStyle(fontSize: 16)),
            Text('Rp25.000', style: TextStyle(fontSize: 16)),
          ],
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Total', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Rp25.000', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }
}
