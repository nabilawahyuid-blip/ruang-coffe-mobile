import 'package:flutter/material.dart';
import 'package:pegawai/view/MenuKopi/MenuKopi_edit.dart';
import 'package:pegawai/controller/MenuKopiManager.dart';

class MenuKopiDetail extends StatefulWidget {
  final int? idMenuKopi;
  const MenuKopiDetail({Key? key, required this.idMenuKopi}) : super(key: key);

  @override
  State<MenuKopiDetail> createState() => _MenuKopiDetailState();
}

class _MenuKopiDetailState extends State<MenuKopiDetail> {
  final List<Color> gradientGreenStarbucks = [
    const Color(0xFF00704A),
    const Color(0xFF00A86B),
  ];

  late Future<Map<String, dynamic>> kopiDetail;

  @override
  void initState() {
    super.initState();
    kopiDetail = MenuKopiManager().getDetailKopi(context, widget.idMenuKopi);
  }

  void _edit(Map<String, dynamic> kopi) async {
    final Map<String, dynamic> kopiData = {
      'id_menu_outlet': kopi['id_menu_outlet'] ?? 0,
      'stok': kopi['stok_menu'] ?? 0,
      'status': kopi['status_menu'] ?? 0,
    };
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MenuKopiEdit(kopi: kopiData),
      ),
    );

    setState(() {
      kopiDetail = MenuKopiManager().getDetailKopi(context, widget.idMenuKopi);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detail Kopi',
          style: TextStyle(
            fontSize: 28,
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
        elevation: 4,
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: kopiDetail,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            final kopi = snapshot.data!;

            final int stok = kopi['stok_menu'] ?? 0;
            final int status = kopi['status_menu'] ?? 0;

            return Container(
              color: const Color(0xFFF1F8F6), // Background sederhana warna hijau muda
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 6,
                    shadowColor: Colors.black38,
                    color: const Color(0xFFFFFFFF), // Warna putih untuk kartu
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              // Gambar Kopi
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  kopi['gambar_kopi'] ?? 'https://via.placeholder.com/150',
                                  width: 100,
                                  height: 100,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(Icons.broken_image, size: 50);
                                  },
                                ),
                              ),
                              const SizedBox(width: 15),
                              // Detail Kopi
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      kopi['nama_kopi'] ?? 'Nama Kopi',
                                      style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Rp. ${kopi['harga_kopi'] ?? '0'}',
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF00704A),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          // Deskripsi
                          Text(
                            kopi['deskripsi_kopi'] ?? 'Deskripsi tidak tersedia',
                            textAlign: TextAlign.justify,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 15),
                          // Stok dan Status
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Stok: $stok',
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: Colors.black87,
                                ),
                              ),
                              Text(
                                status == 1 ? 'Ready' : 'Not Ready',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: status == 1
                                      ? const Color(0xFF00704A)
                                      : Colors.redAccent,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Tombol Edit
                  ElevatedButton(
                    onPressed: () => _edit(kopi),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00A86B),
                      foregroundColor: Colors.white,
                      shadowColor: Colors.black45,
                      elevation: 6,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 110, vertical: 15),
                    ),
                    child: const Text(
                      'Edit',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else {
            return const Center(child: Text('Data tidak ditemukan'));
          }
        },
      ),
    );
  }
}
