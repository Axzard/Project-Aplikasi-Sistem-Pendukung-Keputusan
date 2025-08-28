import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:aplikasi_sirjuku/models/data_jurusan.dart';

class KelolaJurusan {

  // Fungsi tambahJurusan
  static Future<Map<String, dynamic>> tambahJurusan(Jurusan jurusan) async {
    try {
      await FirebaseFirestore.instance.collection('Jurusan_Tabel').add({
        'namaJurusan': jurusan.namaJurusan,
        'deskripsiJurusan': jurusan.deskripsiJurusan,
        'gambarJurusan': jurusan.gambarBase64,
      });

      return {'success': true, 'message': 'Jurusan Ditambahkan'};
    } catch (e) {
      return {'success': false, 'message': 'Gagal menambah jurusan: $e'};
    }
  }

  // Fungsi ubahJurusan()
  static Future<Map<String, dynamic>> ubahJurusan(Jurusan jurusan) async {
    if (jurusan.id.isEmpty) {
      return {'success': false, 'message': 'ID jurusan tidak valid.'};
    }

    try {
      await FirebaseFirestore.instance
          .collection('Jurusan_Tabel')
          .doc(jurusan.id)
          .update(jurusan.toMap());

      return {'success': true, 'message': 'Data Diperbarui'};
    } catch (e) {
      return {'success': false, 'message': 'Gagal memperbarui jurusan: $e'};
    }
  }

  // Fungsi hapusJurusan()
  static Future<Map<String, dynamic>> hapusJurusan(String jurusanId) async {
    try {
      await FirebaseFirestore.instance
          .collection('Jurusan_Tabel')
          .doc(jurusanId)
          .delete();

      return {'success': true, 'message': 'Jurusan Dihapus'};
    } catch (e) {
      return {'success': false, 'message': 'Gagal menghapus jurusan: $e'};
    }
  }

  // Fungsi lihatJurusan()
  static Future<Jurusan?> lihatJurusan(String id) async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('Jurusan_Tabel')
          .doc(id)
          .get();

      if (doc.exists) {
        final data = doc.data()!;
        return Jurusan(
          id: doc.id,
          namaJurusan: data['namaJurusan'] ?? '',
          deskripsiJurusan: data['deskripsiJurusan'] ?? '',
          gambarBase64: data['gambarJurusan'] ?? '',
        );
      } else {
        return null;
      }
    } catch (e) {
      print('Error saat melihat jurusan: $e');
      return null;
    }
  }

  // Fungsi uploadGambarJurusan()
  static Future<File?> uploadGambarJurusan() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      return File(picked.path);
    }
    return null;
  }

   // Fungsi getJurusan()
  static Future<List<Jurusan>> getJurusan() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('Jurusan_Tabel')
          .get();

      return snapshot.docs.map((doc) {
        final data = doc.data();
        return Jurusan(
          id: doc.id,
          namaJurusan: data['namaJurusan'] ?? '',
          deskripsiJurusan: data['deskripsiJurusan'] ?? '',
          gambarBase64: data['gambarJurusan'] ?? '',
        );
      }).toList();
    } catch (e) {
      print('Gagal mengambil data jurusan: $e');
      return [];
    }
  }

}

