import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:pegawai/controller/session_provider.dart';

class SettingController {
  final SupabaseClient _supabaseClient = Supabase.instance.client;

  Future<void> updateStatus({required int id, required int status}) async {
    try {
      final response = await _supabaseClient.from('outlet').update({
        'status': status, 
      }).eq('id_outlet', id);

      print('Status berhasil diperbarui: $response');
    } catch(e) {
      print('Error updating menu: $e');
      throw Exception('Failed to update menu');
    }
  }

  Future<void> logout(BuildContext context) async {
    try {
      await _supabaseClient.auth.signOut();

      final sessionProvider = Provider.of<SessionProvider>(context, listen: false);
      sessionProvider.clearOutletId();

      print("Session cleared successfully.");
    } catch (error) {
      print("Error saat logout: $error");
    }
  }
}
