import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pegawai/controller/session_provider.dart';
import 'package:pegawai/controller/setting.dart';
import 'package:pegawai/view/LoginScreen.dart';

class Setting extends StatefulWidget {
  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  final SettingController _setting = SettingController();
  bool isStoreOpen = true;

  Future<void> _updateStoreStatus() async {
    try {
      final sessionProvider = Provider.of<SessionProvider>(context, listen: false);
      final id = sessionProvider.outletId;

      if (id == null) {
        print("Error: Outlet ID tidak ditemukan.");
        return;
      }

      final int status = isStoreOpen ? 1 : 0;

      await _setting.updateStatus(id: id, status: status);

      print("Store status updated successfully.");
    } catch (error) {
      print("Error saat memperbarui status toko: $error");
    }
  }

  void _logout() async {
    try {
      await _setting.logout(context);
      print("User session has been cleared.");
    } catch (error) {
      print("Error saat logout: $error");
    }

    Navigator.pushReplacement(
      context, MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: Icon(Icons.store, color: Colors.green),
              title: Text('Status Toko', style: TextStyle(fontSize: 18)),
              trailing: Switch(
                value: isStoreOpen,
                onChanged: (value) {
                  setState(() {
                    isStoreOpen = value;
                  });
                  _updateStoreStatus();
                },
              ),
            ),
            Divider(),

            // Logout
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text('Logout', style: TextStyle(fontSize: 18, color: Colors.red)),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Logout'),
                    content: Text('Apakah anda mau keluar?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          _logout();
                        },
                        child: Text('Logout', style: TextStyle(color: Colors.red)),
                      ),
                    ],
                  ),
                );
              },
            ),
            Divider(),
          ],
        ),
      ),
    );
  }
}
