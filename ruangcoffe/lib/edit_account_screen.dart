import 'package:flutter/material.dart';
import 'custom_elevated_button.dart';

class EditAccountScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.close, color: Colors.green),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Akun Saya', style: TextStyle(color: Colors.green)),
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
      ),
      body: SingleChildScrollView(  // Wrap the body with SingleChildScrollView
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 16),
              Text(
                'Member sejak: 15 November 2024',
                style: TextStyle(color: Colors.grey),
              ),
              SizedBox(height: 16),
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage('assets/profile_image.png'), // Replace with actual image
                  ),
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.green,
                    child: Icon(Icons.edit, color: Colors.white, size: 16),
                  ),
                ],
              ),
              SizedBox(height: 32),
              _buildTextField(context, label: 'Email', initialValue: 'nabilaw791@gmail.com'),
              _buildTextField(context, label: 'Tanggal Lahir'),
              _buildTextField(context, label: 'Jenis Kelamin'),
              _buildTextField(context, label: 'Masukkan Nomor Ponsel', initialValue: '+6289672285153', enabled: false),
              SizedBox(height: 24),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('HUBUNGKAN AKUN', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              SwitchListTile(
                title: Text('Google'),
                value: true,
                onChanged: (bool value) {},
                activeColor: Colors.green,
              ),
              Divider(),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('LAINNYA', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              ListTile(
                leading: Icon(Icons.delete, color: Colors.red),
                title: Text('HAPUS AKUN', style: TextStyle(color: Colors.red)),
                onTap: () {
                  // Add delete account functionality here
                },
              ),
              SizedBox(height: 24),  // Add some space before the button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Add save functionality here
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green, // Corrected here
                    padding: EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text('SIMPAN', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(BuildContext context, {required String label, String? initialValue, bool enabled = true}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Colors.green)),
        TextField(
          controller: TextEditingController(text: initialValue),
          enabled: enabled,
          decoration: InputDecoration(
            border: UnderlineInputBorder(),
            isDense: true,
          ),
        ),
        SizedBox(height: 16),
      ],
    );
  }
}
