import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'referal_page.dart'; // Import ReferalPage
import 'edit_account_screen.dart'; // Import EditAccountScreen
import 'alamat_page.dart'; // Import AlamatPage
import 'panduan_layanan.dart'; // Import PanduanLayananPage
import 'metode_pembayaran.dart'; // Import MetodePembayaranPage
import 'pusat_bantuan.dart';

class AccountScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Akun'),
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.black),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: ListView(
        children: [
          // Edit Account
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => EditAccountScreen()),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.green,
                    child: Icon(Icons.person, size: 40, color: Colors.white),
                  ),
                  SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ANAKPAKLURAH',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '+6289672285153',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  Spacer(),
                  Icon(Icons.arrow_forward_ios, color: Colors.grey),
                ],
              ),
            ),
          ),
          Divider(),
          // Share the Sip
          ListTile(
            leading: Icon(Icons.card_giftcard, color: Colors.green),
            title: Text('Share the Sip'),
            subtitle: Text('Bagikan kode referral, dapatkan hadiah'),
            trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ReferalPage()),
              );
            },
          ),
          Divider(),
          // Alamat Tersimpan
          ListTile(
            leading: Icon(Icons.location_on, color: Colors.green),
            title: Text('Alamat Tersimpan'),
            trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AlamatPage()),
              );
            },
          ),
          // Pusat Bantuan
          ListTile(
            leading: Icon(Icons.help_outline, color: Colors.green),
            title: Text('Pusat Bantuan'),
            trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PusatBantuanPage()),
              );
            },
          ),
          // Metode Pembayaran
          ListTile(
            leading: Icon(Icons.payment, color: Colors.green),
            title: Text('Pembayaran'),
            trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MetodePembayaran()),
              );
            },
          ),
          // Panduan Layanan
          ListTile(
            leading: Icon(Icons.book, color: Colors.green),
            title: Text('Panduan Layanan'),
            trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PanduanLayananPage()),
              );
            },
          ),
          Divider(),
          _buildListTile(Icons.privacy_tip, 'Kebijakan Privasi'),
          _buildSocialMediaRow(),
          Divider(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Butuh Bantuan?', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(FontAwesomeIcons.whatsapp, color: Colors.green),
                    SizedBox(width: 8),
                    Text('Fore Customer Service (chat only)', style: TextStyle(color: Colors.green)),
                    Spacer(),
                    Text('0812-1111-8456', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
          Divider(),
          Center(
            child: Text('Version 4.1.36', style: TextStyle(color: Colors.grey)),
          ),
          SizedBox(height: 16),
          Center(
            child: TextButton(
              onPressed: () {
                // Logout function can be added here
              },
              child: Text('Logout', style: TextStyle(color: Colors.red)),
            ),
          ),
        ],
      ),
    );
  }

  ListTile _buildListTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.green),
      title: Text(title),
      trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey),
    );
  }

  Widget _buildSocialMediaRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(FontAwesomeIcons.instagram, color: Colors.pink, size: 30),
          SizedBox(width: 16),
          Icon(FontAwesomeIcons.facebook, color: Colors.blue, size: 30),
          SizedBox(width: 16),
          Icon(FontAwesomeIcons.youtube, color: Colors.red, size: 30),
          SizedBox(width: 16),
          Icon(FontAwesomeIcons.tiktok, color: Colors.black, size: 30),
        ],
      ),
    );
  }
}
