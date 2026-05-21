import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:mime/mime.dart';
import 'package:flutter/widgets.dart';

class KopiManager {
  final SupabaseClient _kopi = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getKopi() async {
    try {
      final response = await _kopi.from('menukopi').select();
      if (response != null) {
        return List<Map<String, dynamic>>.from(response);
      }
      return [];
    } catch (error) {
      print('Error fetching data: $error');
      return [];
    }
  }

  Future<Map<String, dynamic>?> getDetailKopi(int? idMenuKopi) async {
    try {
      if (idMenuKopi == null) {
        throw Exception('ID Menu Kopi is not provided');
      }

      final response = await _kopi
        .from('menukopi')
        .select()
        .eq('id_kopi', idMenuKopi)
        .single(); // Ambil satu data

      return Map<String, dynamic>.from(response); // Kembalikan sebagai Map
    } catch (error) {
      print('Error fetching detail kopi: $error');
      return null; // Kembalikan null jika gagal
    }
  }

  Future<void> addKopi({required String nama, required String deskripsi, required double harga, File? image}) async{
    try {
      String? imageUrl;
      if (image != null) {
        final mimeType = lookupMimeType(image.path);
        if (mimeType == null) {
          throw Exception('Format file tidak dikenal');
        }

        final fileExtension = mimeType.split('/').last;

        final fileName ='menu-${DateTime.now().millisecondsSinceEpoch}.$fileExtension';

        final storageResponse = await _kopi.storage
          .from('menu-kopi')
          .upload(fileName, image);

        if (storageResponse.isEmpty) {
          throw Exception('Failed to upload image');
        }

        imageUrl = _kopi.storage.from('menu-kopi').getPublicUrl(fileName);
      }

      final response = await _kopi.from('menukopi').insert({
        'nama_kopi': nama,
        'deskripsi_kopi': deskripsi,
        'harga_kopi': harga,
        'gambar_kopi': imageUrl,
      }).select();

      if (response.isEmpty) {
      throw Exception('Gagal menambahkan menu kopi');
      }

      // Ambil id_kopi dari respons
      final int idKopi = response[0]['id_kopi'];

      // Masukkan data ke tabel 'menu_outlet'
      await addMenuToOutlets(idKopi: idKopi,);

      print('Menu berhasil ditambahkan: $response');
    } catch (e) {
      print('Error: $e');
      throw Exception('Failed to add menu');
    }
  }

  Future<void> addMenuToOutlets({ required int idKopi,}) async {
    try {
      int stok = 10;
      int status = 0;
      // Ambil semua outlet dari tabel 'outlet'
      final outlets = await _kopi.from('outlet').select();

      if (outlets == null || outlets.isEmpty) {
        throw Exception('Tidak ada outlet ditemukan');
        return;
      }

      // Siapkan data untuk disisipkan
      final List<Map<String, dynamic>> menuOutletData = [];
      for (var outlet in outlets) {
        menuOutletData.add({
          'id_kopi': idKopi,
          'id_outlet': outlet['id_outlet'], // Pastikan kolom sesuai dengan struktur tabel
          'stok_menu': stok,
          'status_menu': status,
        });
      }

      // Masukkan data ke tabel 'menu_outlet'
      final response = await _kopi.from('menu_outlet').insert(menuOutletData);

      print('Response dari insert ke menukopi: $response');
      print('Response dari query outlet: $outlets');
      print('Menu berhasil ditambahkan ke semua outlet: $response');
    } catch (e) {
      print('Error adding menu to outlets: $e');
      throw Exception('Gagal menambahkan menu ke outlet');
    }
  }



  Future<void> deleteImage(String imagePath, String bucketName) async {
    try {
      await _kopi.storage.from(bucketName).remove([imagePath]);
      print('Gambar berhasil dihapus: $imagePath');
    } catch (e) {
      print('Error deleting image: $e');
      throw Exception('Gagal menghapus gambar');
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      await _kopi.from('menukopi').delete().eq('id_kopi', id);
      print('Produk berhasil dihapus dengan ID: $id');
    } catch (e) {
      print('Error deleting product: $e');
      throw Exception('Gagal menghapus data');
    }
  }


  Future<void> updateKopi({required int id, required String nama, required String deskripsi, required double harga, File? image, String? oldImageUrl,}) async {
    try {
      String? newImageUrl = oldImageUrl;

      if (image != null) {
        if (oldImageUrl != null && oldImageUrl.isNotEmpty) {
          await deleteImage(oldImageUrl, 'menu-kopi');
        }

        final mimeType = lookupMimeType(image.path);
        if (mimeType == null) {
          throw Exception('Format file tidak dikenal');
        }

        final fileExtension = mimeType.split('/').last;
        final fileName = 'menu-${DateTime.now().millisecondsSinceEpoch}.$fileExtension';

        final storageResponse = await _kopi.storage
          .from('menu-kopi')
          .upload(fileName, image);

        if (storageResponse.isEmpty) {
          throw Exception('Failed to upload new image');
        }

        newImageUrl = _kopi.storage.from('menu-kopi').getPublicUrl(fileName);
      }

      final response = await _kopi.from('menukopi').update({
        'nama_kopi': nama,
        'deskripsi_kopi': deskripsi,
        'harga_kopi': harga,
        if (newImageUrl != null) 'gambar_kopi': newImageUrl,
      }).eq('id_kopi', id);

      print('Menu berhasil diperbarui: $response');
    } catch (e) {
      print('Error updating menu: $e');
      throw Exception('Failed to update menu');
    }
  }
}