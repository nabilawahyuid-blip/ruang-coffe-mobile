import 'package:flutter/material.dart';

class MetodePembayaran extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pilih Pembayaran'),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.credit_card, color: Colors.green),
            title: Text('Kartu Kredit'),
            subtitle: Text('Pembayaran Terhubung'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => KartuKreditPage(),
                ),
              );
            },
          ),
          Divider(),
          ListTile(
            leading: Image.asset('assets/images/da.png', width: 40),
            title: Text('Dana'),
            subtitle: Text('Aktifkan Sekarang'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DanaPage(),
                ),
              );
            },
          ),
          ListTile(
            leading: Image.asset('assets/images/g.png', width: 40),
            title: Text('Gopay'),
            subtitle: Text('Aktifkan Sekarang'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => GopayPage(),
                ),
              );
            },
          ),
          ListTile(
            leading: Image.asset('assets/images/o.png', width: 40),
            title: Text('OVO'),
            subtitle: Text('Aktifkan Sekarang'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => OVOPage(),
                ),
              );
            },
          ),
          ListTile(
            leading: Image.asset('assets/images/s.png', width: 40),
            title: Text('ShopeePay'),
            subtitle: Text('Aktifkan Sekarang'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ShopeePayPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class KartuKreditPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kartu Kredit'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Text('Halaman Kartu Kredit'),
      ),
    );
  }
}

class DanaPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dana'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Text('Halaman Dana'),
      ),
    );
  }
}

class GopayPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gopay'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Text('Halaman Gopay'),
      ),
    );
  }
}

class OVOPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('OVO'),
        backgroundColor: Colors.purple,
      ),
      body: Center(
        child: Text('Halaman OVO'),
      ),
    );
  }
}

class ShopeePayPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ShopeePay'),
        backgroundColor: Colors.orange,
      ),
      body: Center(
        child: Text('Halaman ShopeePay'),
      ),
    );
  }
}