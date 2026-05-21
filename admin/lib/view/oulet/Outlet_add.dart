import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../controller/OutletManager.dart';
import '../Sidebar.dart';

class MenuOutlet_add extends StatefulWidget {
  @override
  State<MenuOutlet_add> createState() => _MenuOutlet_add();
}

class _MenuOutlet_add extends State<MenuOutlet_add> {
  final OutletManager _outletmanager = OutletManager();

  final TextEditingController _nama = TextEditingController();
  final TextEditingController _alamat = TextEditingController();
  final TextEditingController _tlp = TextEditingController();
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();

  LatLng? _selectedLocation; // Lokasi yang dipilih dari peta

  // Fungsi untuk menampilkan dialog peta
  void _showMapPopup() {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      LatLng? tempLocation; // Lokasi sementara untuk dialog peta

      return StatefulBuilder(
        builder: (BuildContext context, StateSetter setDialogState) {
          return AlertDialog(
            contentPadding: EdgeInsets.zero,
            content: SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              height: MediaQuery.of(context).size.height * 0.6,
              child: FlutterMap(
                options: MapOptions(
                  center: LatLng(-6.200000, 106.816666), // Jakarta sebagai default
                  zoom: 13.0,
                  onTap: (tapPosition, point) {
                    print("Koordinat dipilih: $point");
                    setDialogState(() {
                      tempLocation = point; // Perbarui lokasi sementara
                    });
                  },
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                    subdomains: ['a', 'b', 'c'],
                  ),
                  if (tempLocation != null)
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: tempLocation!,
                          builder: (ctx) => const Icon(
                            Icons.location_on,
                            color: Colors.red,
                            size: 40,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text("Batal"),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (tempLocation != null) {
                      setState(() {
                        _selectedLocation = tempLocation; // Simpan lokasi ke state utama
                      });
                      Navigator.of(context).pop();
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Silakan pilih lokasi terlebih dahulu."),
                        ),
                      );
                    }
                  },
                  child: const Text("Pilih"),
                ),
              ],
            );
          },
        );
      },
    );
  }


  // Fungsi untuk menambahkan outlet
  void _add() async {
    try {
      String nama = _nama.text.trim();
      String alamat = _alamat.text.trim();
      String tlp = _tlp.text.trim();
      String username = _username.text.trim();
      String password = _password.text.trim();

      if (nama.isEmpty ||
          alamat.isEmpty ||
          tlp.isEmpty ||
          username.isEmpty ||
          password.isEmpty ||
          _selectedLocation == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Isi semua kolom dan pilih lokasi!')),
        );
        return;
      }

      await _outletmanager.addOutlet(
        nama: nama,
        alamat: alamat,
        tlp: tlp,
        username: username,
        password: password,
        latitude: _selectedLocation!.latitude,
        longitude: _selectedLocation!.longitude,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Outlet berhasil ditambahkan!')),
      );

      // Reset form
      _nama.clear();
      _alamat.clear();
      _tlp.clear();
      _username.clear();
      _password.clear();
      setState(() {
        _selectedLocation = null;
      });

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => SidebarNavigation(1)),
      );
    } catch (e) {
      print(e);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menambah outlet: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Color> gradientGreenStarbucks = [
      const Color(0xFF00704A),
      const Color(0xFF00A86B),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tambah Outlet',
          style: TextStyle(
              fontSize: 25, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: gradientGreenStarbucks,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 25),
                TextField(
                  controller: _nama,
                  decoration: const InputDecoration(
                    labelText: 'Nama',
                    border: UnderlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: _alamat,
                  decoration: const InputDecoration(
                    labelText: 'Alamat',
                    border: UnderlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: _tlp,
                  decoration: const InputDecoration(
                    labelText: 'Telephone',
                    border: UnderlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: _username,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    border: UnderlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: _password,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: UnderlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: _showMapPopup,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00704A),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                  ),
                  child: Text(
                    _selectedLocation == null
                        ? 'Pilih Lokasi'
                        : 'Lokasi: (${_selectedLocation!.latitude.toStringAsFixed(5)}, ${_selectedLocation!.longitude.toStringAsFixed(5)})',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(height: 150),
                ElevatedButton(
                  onPressed: _add,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00704A),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                    padding: const EdgeInsets.fromLTRB(80, 10, 80, 15),
                  ),
                  child: const Text('Tambah', style: TextStyle(fontSize: 30)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
