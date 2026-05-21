import 'package:admin/view/oulet/Outlet_detail.dart';
import 'package:flutter/material.dart';
import '../../controller/OutletManager.dart';
import 'Outlet_add.dart';

class MenuOutlet extends StatefulWidget {
  @override
  State<MenuOutlet> createState() => _MenuOutletState();
}

class _MenuOutletState extends State<MenuOutlet> {
  final OutletManager _outletmanager = OutletManager();

  @override
  Widget build(BuildContext context) {
    final List<Color> gradientGreenStarbucks = [
      const Color(0xFF00704A),
      const Color(0xFF00A86B),
    ];
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 152, 213, 182),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MenuOutlet_add()),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: gradientGreenStarbucks,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.add, color: Colors.white),
                    SizedBox(width: 10),
                    Text(
                      'Tambah',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: FutureBuilder<List<Map<String, dynamic>>>(
                future: _outletmanager.getOutlet(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  final data = snapshot.data;
                  if (data == null || data.isEmpty) {
                    return const Center(child: Text('No data found'));
                  }

                  return ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final outlet = data[index];
                      final bool isOpen = outlet['status'] == 1;

                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 5,
                        shadowColor: Colors.grey.shade300,
                        child: ListTile(
                          title: Text(
                            outlet['nama'] ?? 'Tanpa Nama',
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            outlet['alamat'] ?? 'Alamat tidak tersedia',
                            style: const TextStyle(fontSize: 13),
                          ),
                          trailing: Icon(
                            isOpen ? Icons.check_circle : Icons.cancel,
                            color: isOpen ? Colors.green : Colors.red,
                            size: 30,
                          ),
                          onTap: () {
                            Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => OutletDetail(outlet: outlet),
                            ),
                          );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
