import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';
import 'package:flutter/widgets.dart';
import 'package:pegawai/controller/session_provider.dart';

class MenuKopiManager {
  final SupabaseClient _kopi = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getKopi(BuildContext context) async {
    try {
      final session = Provider.of<SessionProvider>(context, listen: false);
      final idOutlet = session.outletId;

      if (idOutlet == null) {
        throw Exception('ID Outlet is not available');
      }

      // Ambil data menu berdasarkan ID outlet
      final response = await _kopi
        .from('view_menu_outlet')
        .select()
        .eq('id_outlet', idOutlet);

      if (response != null) {
        return List<Map<String, dynamic>>.from(response);
      }

      return [];
    } catch (error) {
      print('Error fetching data: $error');
      return [];
    }
  }

  Future<Map<String, dynamic>> getDetailKopi(BuildContext context, int? idMenuKopi) async {
    try {
      final session = Provider.of<SessionProvider>(context, listen: false);
      final idOutlet = session.outletId;

      if (idOutlet == null) {
        throw Exception('ID Outlet is not available');
      }

      if (idMenuKopi == null) {
        throw Exception('ID Menu Kopi is not provided');
      }

      final response = await _kopi
        .from('view_menu_outlet')
        .select()
        .eq('id_menu_outlet', idMenuKopi)
        .single();

      if (response != null && response.isNotEmpty) {
        return Map<String, dynamic>.from(response);
      } else {
        throw Exception('Detail Kopi not found');
      }
    } catch (error) {
      print('Error fetching detail kopi: $error');
      return {};  // return empty map or handle differently
    }
  }

  Future<void> updateMenu({required int id, required stok, required status}) async {
    try {
      final response = await _kopi.from('menu_outlet').update({
        'stok_menu': stok, 
        'status_menu': status, 
      }).eq('id_menu_outlet', id);

      print('Menu berhasil diperbarui: $response');
    } catch(e) {
      print('Error updating menu: $e');
      throw Exception('Failed to update menu');
    }
  }

}
