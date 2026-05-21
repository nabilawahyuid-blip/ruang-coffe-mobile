import 'package:flutter/material.dart';
import 'package:pegawai/controller/MenuKopiManager.dart';
import 'package:pegawai/view/MenuKopi/MenuKopi_detail.dart';

class MenuKopiEdit extends StatefulWidget {
  final Map<String, dynamic> kopi;

  const MenuKopiEdit({Key? key, required this.kopi}) : super(key: key);

  @override
  State<MenuKopiEdit> createState() => _MenuKopiEditState();
}

class _MenuKopiEditState extends State<MenuKopiEdit> {
  late int stok;
  late int status;
  late int idMenuOutlet;

  final MenuKopiManager _menuKopiManager = MenuKopiManager();

  @override
  void initState() {
    super.initState();
    stok = widget.kopi['stok'] ?? 0;
    status = widget.kopi['status'] ?? 0;
    idMenuOutlet = widget.kopi['id_menu_outlet'] ?? 0;
  }

  void _increaseStok() {
    setState(() {
      stok++;
    });
  }

  void _decreaseStok() {
    if (stok > 0) {
      setState(() {
        stok--;
      });
    }
  }

  Future<void> _update() async {
    try {
      await _menuKopiManager.updateMenu(
        id: idMenuOutlet,
        stok: stok,
        status: status,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Perubahan telah disimpan!')),
      );

      Navigator.pop(context, true);
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan perubahan: $error')),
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
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF00704A),
                const Color(0xFF00A86B),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 4,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Stok
              const Text(
                'Stok',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 10),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove, size: 30),
                        onPressed: _decreaseStok,
                      ),
                      Text(
                        '$stok',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add, size: 30),
                        onPressed: _increaseStok,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Section Status
              const Text(
                'Status',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 10),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Radio<int>(
                        value: 1,
                        groupValue: status,
                        onChanged: (int? value) {
                          setState(() {
                            status = value!;
                          });
                        },
                      ),
                      const Text(
                        'Ready',
                        style: TextStyle(fontSize: 18),
                      ),
                      const SizedBox(width: 20),
                      Radio<int>(
                        value: 0,
                        groupValue: status,
                        onChanged: (int? value) {
                          setState(() {
                            status = value!;
                          });
                        },
                      ),
                      const Text(
                        'Not Ready',
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 260),

              // Save Button
              Center(
                child: ElevatedButton(
                  onPressed: _update,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00A86B),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 85, vertical: 15),
                  ),
                  child: const Text(
                    'Simpan',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
