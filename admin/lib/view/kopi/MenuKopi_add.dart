import 'dart:async';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../../controller/KopiManager.dart';
import '../Sidebar.dart';

class MenuKopi_add extends StatefulWidget {
  @override
  State<MenuKopi_add> createState() => _MenuKopi_add();
}

class _MenuKopi_add extends State<MenuKopi_add> {
  final List<Color> gradientGreenStarbucks = [
    const Color(0xFF00704A),
    const Color(0xFF00A86B),
  ];

  File? _image;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedImage = await _picker.pickImage(source: source);
    if (pickedImage != null) {
      setState(() {
        _image = File(pickedImage.path);
      });
    }
  }

  final TextEditingController _nama = TextEditingController();
  final TextEditingController _deskripsi = TextEditingController();
  final TextEditingController _harga = TextEditingController();

  final KopiManager _supabaseService = KopiManager();
  void _add() async{
    try {
      String nama = _nama.text.trim();
      String deskripsi = _deskripsi.text.trim();
      double harga = double.parse(_harga.text.trim());

      if (nama.isEmpty || deskripsi.isEmpty || harga <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Isi semua kolom dengan benar!')),
        );
        return;
      }

      await _supabaseService.addKopi(
        nama: nama,
        deskripsi: deskripsi,
        harga: harga,
        image: _image,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Menu berhasil ditambahkan!')),
      );

      _nama.clear();
      _deskripsi.clear();
      _harga.clear();
      setState(() {
        _image = null;
      });

      Navigator.push(
        context, MaterialPageRoute(builder: (context) => SidebarNavigation(0)),
      );
    } catch (e) {
      print(e);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menambah menu: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tambah Kopi',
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
                const SizedBox(height: 20),
                TextField(
                  controller: _nama,
                  decoration: const InputDecoration(
                    labelText: 'Nama',
                    border: UnderlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _deskripsi,
                  decoration: const InputDecoration(
                    labelText: 'Deskripsi',
                    border: UnderlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _harga,
                  decoration: const InputDecoration(
                    labelText: 'Harga',
                    border: UnderlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () => _pickImage(ImageSource.gallery),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 0, 174, 81),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                    padding: const EdgeInsets.fromLTRB(10, 10, 10, 15)
                  ),
                  child: const Text(
                    'Upload Gambar',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: _image != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            _image!,
                            width: 180,
                            height: 180,
                            fit: BoxFit.cover,
                          ),
                        )
                      : const Center(
                          child: Text(
                            'Belum ada gambar',
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ),
                ),
                const SizedBox(height: 35),
                ElevatedButton(
                  onPressed: _add,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 0, 174, 81),
                    foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  padding: const EdgeInsets.fromLTRB(80, 10, 80, 15)),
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
