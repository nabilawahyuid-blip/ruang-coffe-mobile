import 'package:flutter/material.dart';
import 'produk_screen.dart'; // Make sure the correct file path is used here.
import 'custom_elevated_button.dart';

class DetailOutlet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF036635), // Starbucks green
        elevation: 1,
        title: Text(
          'Detail Outlet',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Map Image
              Container(
                height: 200,
                color: Colors.grey[300],
                child: Center(
                  child: Icon(Icons.map, color: Colors.grey, size: 100),
                ),
              ),
              SizedBox(height: 16),
              // Distance
              Row(
                children: [
                  Icon(Icons.circle, color: Colors.green, size: 16),
                  SizedBox(width: 8),
                  Text('80.3 M'),
                ],
              ),
              SizedBox(height: 8),
              // Outlet Information
              Text(
                'Cilandak Town Square',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF036635), // Green for title
                ),
              ),
              Text(
                'Cilandak Town Square, Lantai 1, Jl. TB Simatupang Kav. 17, RT.2/RW.1, Cilandak Barat, Cilandak, Jakarta Selatan - 12430',
                style: TextStyle(color: Colors.grey[700]),
              ),
              SizedBox(height: 16),
              // Operational Hours
              Text(
                'Jam operasional',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF036635), // Green for section title
                ),
              ),
              SizedBox(height: 8),
              _buildOperationalHour('Minggu', '10:00 - 22:00 (WIB)'),
              _buildOperationalHour('Senin', '10:00 - 22:00 (WIB)'),
              _buildOperationalHour('Selasa', '10:00 - 22:00 (WIB)'),
              _buildOperationalHour('Rabu', '10:00 - 22:00 (WIB)'),
              _buildOperationalHour('Kamis', '10:00 - 22:00 (WIB)'),
              _buildOperationalHour('Jumat', '10:00 - 22:00 (WIB)'),
              _buildOperationalHour('Sabtu', '10:00 - 22:00 (WIB)'),
              SizedBox(height: 16),
              // Contact and Location Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    icon: Icon(Icons.phone, color: Color(0xFF036635)),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: Icon(Icons.location_on, color: Color(0xFF036635)),
                    onPressed: () {},
                  ),
                ],
              ),
              SizedBox(height: 16),
              // Select Location Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ProdukScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF036635), // Starbucks green
                  ),
                  child: Text(
                    'PILIH LOKASI INI',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOperationalHour(String day, String time) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            day,
            style: TextStyle(color: Colors.grey[700]),
          ),
          Text(
            time,
            style: TextStyle(color: Colors.grey[700]),
          ),
        ],
      ),
    );
  }
}
