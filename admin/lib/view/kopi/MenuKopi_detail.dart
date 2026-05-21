import 'package:flutter/material.dart';
import 'MenuKopi_edit.dart';
import '../../controller/KopiManager.dart';
import '../Sidebar.dart';
import 'package:flutter/widgets.dart';

class MenuKopi_detail extends StatefulWidget {
  final int? idMenuKopi;

  const MenuKopi_detail({Key? key, required this.idMenuKopi}) : super(key: key);

  @override
  State<MenuKopi_detail> createState() => _MenuKopiDetailState();
}

class _MenuKopiDetailState extends State<MenuKopi_detail> {
  final List<Color> gradientGreenStarbucks = [
    const Color(0xFF00704A),
    const Color(0xFF00A86B),
  ];

  final KopiManager _kopiManager = KopiManager();
  Map<String, dynamic>? kopiDetail;

  @override
  void initState() {
    super.initState();
    _fetchKopiDetail();
  }

  Future<void> _fetchKopiDetail() async {
  try {
    final data = await _kopiManager.getDetailKopi(widget.idMenuKopi);
    print('Detail Kopi: $data');
    setState(() {
      kopiDetail = data;
    });
  } catch (e) {
    print('Error: $e'); // Debugging
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Gagal memuat detail kopi: $e')),
    );
  }
}


  void _edit() {
    if (kopiDetail != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MenuKopi_edit(kopi: kopiDetail!),
        ),
      );
    }
  }

  Future<void> _delete() async {
    if (kopiDetail == null) return;

    final id = kopiDetail!['id_kopi'];
    final imageUrl = kopiDetail!['gambar_kopi'];

    if (id == null || imageUrl == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data kopi tidak valid!')),
      );
      return;
    }

    final imagePath = imageUrl.split('/').last;

    try {
      await _kopiManager.deleteImage(imagePath, 'menu-kopi');
      await _kopiManager.deleteProduct(id);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Menu berhasil dihapus!')),
      );
      Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => SidebarNavigation(0)),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menghapus menu: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detail Kopi',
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
              colors: gradientGreenStarbucks,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 0,
      ),
      body: kopiDetail == null
          ? const Center(child: CircularProgressIndicator())
          : Container(
              color: const Color.fromARGB(255, 191, 255, 242),
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        kopiDetail!['nama_kopi'] ?? 'Nama Kopi',
                        style: const TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          kopiDetail!['gambar_kopi'] ?? 'https://via.placeholder.com/100',
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.broken_image, size: 50);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    kopiDetail!['deskripsi_kopi'] ?? 'Deskripsi tidak tersedia',
                    textAlign: TextAlign.justify,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Rp. ${kopiDetail!['harga_kopi'] ?? '0'}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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
                          foregroundColor: Colors.white,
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
