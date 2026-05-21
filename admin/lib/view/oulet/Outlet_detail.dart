import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../controller/OutletManager.dart';
import '../Sidebar.dart';
import 'Outlet_edit.dart';

class OutletDetail extends StatefulWidget {
  final Map<String, dynamic> outlet;

  const OutletDetail({Key? key, required this.outlet}) : super(key: key);

  @override
  State<OutletDetail> createState() => _OutletDetailState();
}

class _OutletDetailState extends State<OutletDetail> {
  final OutletManager _outletmanager = OutletManager();

  void _edit() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OutletEdit(outlet: widget.outlet),
      ),
    );
  }

  Future<void> _delete() async {
    final id = widget.outlet['id_outlet'];

    if (id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data outlet tidak valid!')),
      );
      return;
    }

    try {
      await _outletmanager.deleteOutlet(id);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Outlet berhasil dihapus!')),
      );

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => SidebarNavigation(1)),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menghapus outlet: $e')),
      );
    }
  }

  @override
  final List<Color> gradientGreen = [
    const Color(0xFF00704A),
    const Color(0xFF00A86B),
  ];

  @override
  Widget build(BuildContext context) {
    // Koordinat latitude dan longitude
    final double latitude = widget.outlet['latitude'] ?? 0.0;
    final double longitude = widget.outlet['longitude'] ?? 0.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detail Outlet',
          style: TextStyle(
            fontSize: 30,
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
              colors: gradientGreen,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 0,
      ),
      body: Container(
        color: const Color.fromARGB(255, 191, 255, 242),
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 170,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15), // Radius untuk membulatkan sudut
                child: FlutterMap(
                  options: MapOptions(
                    center: LatLng(latitude, longitude),
                    zoom: 15.0,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                      subdomains: ['a', 'b', 'c'],
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: LatLng(latitude, longitude),
                          builder: (ctx) => const Icon(
                            Icons.location_on,
                            color: Colors.red,
                            size: 35,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),
            Text(
              widget.outlet['nama'] ?? 'Nama Outlet',
              style: const TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Alamat: ${widget.outlet['alamat'] ?? 'Alamat tidak tersedia'}',
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 25),
            Row(
              children: [
                const Icon(Icons.phone, color: Colors.black54),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    widget.outlet['telephone'] ?? 'Nomor tidak tersedia',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                const Icon(Icons.person, color: Colors.black54),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    widget.outlet['username'] ?? 'Username tidak tersedia',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                const Icon(Icons.lock, color: Colors.black54),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    widget.outlet['password'] ?? 'Password tidak tersedia',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                const Icon(Icons.info, color: Colors.black54),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    widget.outlet['status'] == 1 ? 'Ready' : 'Not Ready',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _edit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 0, 174, 81),
                    foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                    padding: const EdgeInsets.fromLTRB(60, 15, 60, 15),
                  ),
                  child: const Text(
                    'Edit',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.fromLTRB(1, 5, 1, 5),
                  child: IconButton(
                    onPressed: _delete,
                    icon: const Icon(Icons.delete, color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
