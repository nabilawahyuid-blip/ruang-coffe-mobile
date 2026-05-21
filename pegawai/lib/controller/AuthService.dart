import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pegawai/view/Navbar.dart';
import 'package:pegawai/controller/session_provider.dart';
import 'package:provider/provider.dart';

class AuthService {
  Future<void> login(BuildContext context, TextEditingController username, TextEditingController password) async {
    if (username.text.isEmpty || password.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account and Password are required!')),
      );
      return;
    }

    try {
      final response = await Supabase.instance.client
          .from('outlet')
          .select('*')
          .eq('username', username.text)
          .eq('password', password.text)
          .single();

      if (response != null) {
        // Ambil ID outlet dari respons
        final outletId = response['id_outlet'];

        // Simpan ID outlet ke Provider
        final session = Provider.of<SessionProvider>(context, listen: false);
        session.setOutletId(outletId);
        print('$outletId');

        // Navigasi ke halaman utama
        int index = 0;
        Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => Navigation(index)),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login Gagal!')),
        );
      }
    } on PostgrestException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.code}')),
      );
    }
  }
}