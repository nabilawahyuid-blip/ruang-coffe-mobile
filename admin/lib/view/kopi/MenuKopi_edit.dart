import 'dart:async';
import 'package:admin/view/kopi/MenuKopi_detail.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../../controller/KopiManager.dart';
import '../Sidebar.dart';

class MenuKopi_edit extends StatefulWidget {
  final Map<String, dynamic> kopi;

  const MenuKopi_edit({Key? key, required this.kopi}) : super(key: key);

  @override
  State<MenuKopi_edit> createState() => _MenuKopi_edit();
}

class _MenuKopi_edit extends State<MenuKopi_edit> {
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

  late final TextEditingController _nama;
  late final TextEditingController _deskripsi;
  late final TextEditingController _harga;

  final KopiManager _kopiManager = KopiManager();

  @override
  void initState() {
    super.initState();
    _nama = TextEditingController(text: widget.kopi['nama_kopi']);
    _deskripsi = TextEditingController(text: widget.kopi['deskripsi_kopi']);
    _harga = TextEditingController(text: widget.kopi['harga_kopi'].toString());
  }

  @override
  void dispose() {
    _nama.dispose();
    _deskripsi.dispose();
    _harga.dispose();
    super.dispose();
  }

  void _update() async {
    try {
      String nama = _nama.text.trim();
      String deskripsi = _deskripsi.text.trim();
      double harga = double.tryParse(_harga.text.trim()) ?? 0;
      int id = widget.kopi['id_kopi'];

      if (nama.isEmpty || deskripsi.isEmpty || harga <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Isi semua kolom dengan benar!')),
        );
        return;
      }

      await _kopiManager.updateKopi(
        id: id,
        nama: nama,
        deskripsi: deskripsi,
        harga: harga,
        image: _image,
        oldImageUrl: widget.kopi['gambar_kopi'],
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Menu berhasil diperbarui!')),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MenuKopi_detail(idMenuKopi: id)),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal memperbarui menu: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Edit Menu Kopi',
          style: TextStyle(
              fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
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
        child: Padding(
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
                keyboardType: TextInputType.text,
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _deskripsi,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi',
                  border: UnderlineInputBorder(),
                ),
                keyboardType: TextInputType.multiline,
                maxLines: null,
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _harga,
                decoration: const InputDecoration(
                  labelText: 'Harga',
                  border: UnderlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () => _pickImage(ImageSource.gallery),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 0, 174, 81),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(7),
                  ),
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 15),
                ),
                child: const Text(
                  'Ganti Gambar',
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
                          width: 200,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      )
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          widget.kopi['gambar_kopi'] ??
                              'https://via.placeholder.com/200',
                          width: 200,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      ),
              ),
              const SizedBox(height: 60),
              ElevatedButton(
                onPressed: _update,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 0, 174, 81),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(7),
                  ),
                  padding: const EdgeInsets.fromLTRB(80, 10, 80, 15),
                ),
                child: const Text('Simpan', style: TextStyle(fontSize: 30)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
