import 'package:flutter/material.dart';

class OrderHistoryScreen extends StatelessWidget {
  final Color primaryColor = Color(0xFF036635);  // Main theme color

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text('Riwayat Pesanan', style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Text(
              'Pesanan Aktif',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryColor),
            ),
            SizedBox(height: 10),
            buildOrderCard(
              'RuangCoffee Cilanda, Monginsidi', 'Delivery', 
              '739 Main Street, Monginsidi', 'Rumah', 
              'Rp12.000', '12 Km'
            ),
            SizedBox(height: 20),
            Text(
              'Pesanan Sebelumnya',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryColor),
            ),
            SizedBox(height: 10),
            buildOrderCard(
              'RuangCoffee Cilanda, Monginsidi', 'Delivery', 
              '739 Main Street, Monginsidi', 'Rumah', 
              'Rp12.000', '12 Km'
            ),
            SizedBox(height: 10),
            buildOrderCard(
              'RuangCoffee Cilanda, Monginsidi', 'Delivery', 
              '739 Main Street, Monginsidi', 'Rumah', 
              'Rp12.000', '12 Km'
            ),
          ],
        ),
      ),
    );
  }

  Widget buildOrderCard(String pickup, String pickupLabel, String destination, String destinationLabel, String price, String distance) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left Column (Pickup & Destination Info)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Pickup
                Row(
                  children: [
                    Icon(Icons.location_on, color: primaryColor),
                    SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(pickup, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text(pickupLabel, style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 12),
                // Destination
                Row(
                  children: [
                    Icon(Icons.flag, color: primaryColor),
                    SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(destination, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text(destinationLabel, style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            
            // Right Column (Payment & Distance Info)
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Price Info
                Text('Pembayaran', style: TextStyle(color: Colors.grey)),
                SizedBox(height: 6),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    price,
                    style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                SizedBox(height: 12),
                // Distance Info
                Text('Jarak', style: TextStyle(color: Colors.grey)),
                SizedBox(height: 6),
                Text(
                  distance,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
