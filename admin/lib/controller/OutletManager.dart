import 'package:supabase_flutter/supabase_flutter.dart';

class OutletManager {
  final SupabaseClient _outlet = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getOutlet() async {
    try {
      final response = await _outlet.from('outlet').select().order('nama', ascending: true);
      if (response != null) {
        return List<Map<String, dynamic>>.from(response);
      }
      return [];
    } catch (error) {
      print('Error fetching data: $error');
      return [];
    }
  }

  Future<void> addOutlet({required String nama, required String alamat, required String tlp, required String username, required String password, required double latitude, required double longitude,}) async {
    try {
      int status = 0;

      final response = await _outlet.from('outlet').insert({
        'nama': nama,
        'alamat': alamat,
        'telephone': tlp,
        'status': status,
        'username': username,
        'password': password,
        'latitude': latitude,
        'longitude': longitude,
      }).select();

      if (response.isEmpty) {
      throw Exception('Gagal menambahkan outlet');
      }

      // Ambil id_outlet dari response
      final newOutletId = response[0]['id_outlet'];
      print('Outlet berhasil ditambahkan dengan ID: $newOutletId');

      // Ambil semua menu kopi
      final menuKopi = await _outlet.from('menukopi').select();
      if (menuKopi == null || menuKopi.isEmpty) {
        print('Tidak ada menu kopi yang ditemukan.');
        return;
      }

      // Siapkan data untuk dimasukkan ke tabel menu_outlet
      List<Map<String, dynamic>> menuOutletData = [];
      for (var kopi in menuKopi) {
        menuOutletData.add({
          'id_kopi': kopi['id_kopi'],
          'id_outlet': newOutletId,
          'stok_menu': 10,
          'status_menu': 0,
        });
      }

      // Masukkan semua menu kopi ke tabel menu_outlet
      final insertResponse = await _outlet.from('menu_outlet').insert(menuOutletData);
      print('Menu kopi berhasil ditambahkan ke menu_outlet: $insertResponse');

      print('Menu berhasil ditambahkan: $response');
    } catch(e) {
      print('Error: $e');
      throw Exception('Failed to add menu');
    }
  }

  Future<void> updateOutlet({required int id, required String nama, required String alamat, required String tlp, required String username, required String password, required double latitude, required double longitude,}) async {
    try {
      final response = await _outlet.from('outlet').update({
        'nama': nama,
        'alamat': alamat,
        'telephone': tlp,
        'username': username,
        'password': password,
        'latitude': latitude,
        'longitude': longitude,
      }).eq('id_outlet', id);

      print('Menu berhasil diperbarui: $response');
    } catch(e) {
      print('Error updating menu: $e');
      throw Exception('Failed to update menu');
    }
  }

  Future<void> deleteOutlet(int id) async {
    try {
      await _outlet.from('outlet').delete().eq('id_outlet', id);
      print('Produk berhasil dihapus dengan ID: $id');
    } catch (e) {
      print('Error deleting product: $e');
      throw Exception('Gagal menghapus data');
    }
  }
}