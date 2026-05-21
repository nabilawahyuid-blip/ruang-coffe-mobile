import 'dart:async';
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart';
import '../../controller/OutletManager.dart';
import '../Sidebar.dart';

class OutletEdit extends StatefulWidget {
  final Map<String, dynamic> outlet;

  const OutletEdit({Key? key, required this.outlet}) : super(key: key);

  @override
  State<OutletEdit> createState() => _OutletEditState();
}

class _OutletEditState extends State<OutletEdit> {
  final OutletManager _outletManager = OutletManager();

  late final TextEditingController _nama;
  late final TextEditingController _alamat;
  late final TextEditingController _tlp;
  late final TextEditingController _username;
  late final TextEditingController _password;
  late LatLng _selectedLocation;

  @override
  void initState() {
    super.initState();
    _nama = TextEditingController(text: widget.outlet['nama']);
    _alamat = TextEditingController(text: widget.outlet['alamat']);
    _tlp = TextEditingController(text: widget.outlet['telephone']);
    _username = TextEditingController(text: widget.outlet['username']);
    _password = TextEditingController(text: widget.outlet['password']);
    _selectedLocation = LatLng(
      widget.outlet['latitude'] ?? 0.0,
      widget.outlet['longitude'] ?? 0.0,
    );
  }

  @override
  void dispose() {
    _nama.dispose();
    _alamat.dispose();
    _tlp.dispose();
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  void _update() async {
    try {
      int id = widget.outlet['id_outlet'];
      String nama = _nama.text.trim();
      String alamat = _alamat.text.trim();
      String tlp = _tlp.text.trim();
      String username = _username.text.trim();
      String password = _password.text.trim();
      double latitude = _selectedLocation.latitude;
      double longitude = _selectedLocation.longitude;

      if (nama.isEmpty || alamat.isEmpty || tlp.isEmpty || username.isEmpty || password.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Isi semua kolom dengan benar!')),
        );
        return;
      }

      await _outletManager.updateOutlet(
        id: id,
        nama: nama,
        alamat: alamat,
        tlp: tlp,
        username: username,
        password: password,
        latitude: latitude,
        longitude: longitude,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Outlet berhasil diperbarui!')),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SidebarNavigation(1)),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal memperbarui outlet: $e')),
      );
    }
  }

  void _showMapPopup() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        LatLng tempLocation = _selectedLocation;

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              contentPadding: EdgeInsets.zero,
              content: SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                height: MediaQuery.of(context).size.height * 0.6,
                child: FlutterMap(
                  options: MapOptions(
                    center: tempLocation,
                    zoom: 13.0,
                    onTap: (tapPosition, point) {
                      setDialogState(() {
                        tempLocation = point;
                      });
                    },
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                      subdomains: ['a', 'b', 'c'],
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: tempLocation,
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
                    setState(() {
                      _selectedLocation = tempLocation;
                    });
                    Navigator.of(context).pop();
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

  @override
  Widget build(BuildContext context) {
    final List<Color> gradientGreenStarbucks = [
      const Color(0xFF00704A),
      const Color(0xFF00A86B),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Edit Outlet',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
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
      body: SingleChildScrollView(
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
              onPressed: _update,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00704A),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.fromLTRB(80, 10, 80, 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
              child: const Text('Simpan', style: TextStyle(fontSize: 30)),
            ),
          ],
        ),
      ),
    );
  }
}
