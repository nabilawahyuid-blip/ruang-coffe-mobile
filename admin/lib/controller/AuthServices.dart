import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../view/Sidebar.dart';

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
          .from('admin')
          .select('*')
          .eq('username', username.text)
          .eq('password', password.text)
          .single();

      if (response != null) {
        int index = 0;
        Navigator.push(
          context, MaterialPageRoute(builder: (context) => SidebarNavigation(index)),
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
