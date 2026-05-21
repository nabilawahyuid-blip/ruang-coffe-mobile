import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Add intl package to format currency
import 'checkout.dart';  // Import the CheckoutScreen

class CartScreen extends StatefulWidget {
  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // List produk dengan harga dan jumlah awal
  List<Map<String, dynamic>> cartItems = [
    {"name": "Americano", "price": 120000.0, "quantity": 2},
    {"name": "Latte", "price": 110000.0, "quantity": 2},
    {"name": "Mojito", "price": 120000.0, "quantity": 2},
  ];

  double deliveryFee = 35000.0;

  // Fungsi untuk menghitung subtotal
  double get subtotal {
    return cartItems.fold(0, (sum, item) => sum + (item['price'] * item['quantity']));
  }

  // Fungsi untuk menghitung total
  double get total {
    return subtotal + deliveryFee;
  }

  // Fungsi untuk mengurangi jumlah item
  void decreaseQuantity(int index) {
    setState(() {
      if (cartItems[index]['quantity'] > 1) {
        cartItems[index]['quantity']--;
      }
    });
  }

  // Fungsi untuk menambah jumlah item
  void increaseQuantity(int index) {
    setState(() {
      cartItems[index]['quantity']++;
    });
  }

  // Fungsi untuk format Rupiah
  String formatRupiah(double amount) {
    final NumberFormat currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ');
    return currencyFormatter.format(amount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Keranjang', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Color(0xFF036635), // Starbucks Green
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 8.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                    child: ListTile(
                      contentPadding: EdgeInsets.all(10),
                      leading: CircleAvatar(
                        backgroundColor: Color(0xFF036635),
                        child: Text(
                          cartItems[index]['name'][0], 
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(
                        cartItems[index]['name'],
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        formatRupiah(cartItems[index]['price']),
                        style: TextStyle(color: Colors.grey),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.remove, color: Color(0xFF036635)),
                            onPressed: () => decreaseQuantity(index),
                          ),
                          Text('${cartItems[index]['quantity']}'),
                          IconButton(
                            icon: Icon(Icons.add, color: Color(0xFF036635)),
                            onPressed: () => increaseQuantity(index),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Subtotal', style: TextStyle(fontWeight: FontWeight.bold)),
                Text(formatRupiah(subtotal), style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Delivery Fee', style: TextStyle(fontWeight: FontWeight.bold)),
                Text(formatRupiah(deliveryFee), style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  formatRupiah(total),
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF036635)),
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigate to CheckoutScreen when the button is clicked
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CheckoutScreen()),
                );
              },
              child: Text('CHECK OUT'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF036635), // Use backgroundColor instead of primary
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
