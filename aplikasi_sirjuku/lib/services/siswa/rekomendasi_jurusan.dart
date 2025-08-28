import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:aplikasi_sirjuku/models/minat.dart';
import 'package:aplikasi_sirjuku/models/bakat.dart';
import 'package:aplikasi_sirjuku/models/nilai_mapel.dart';
import 'package:aplikasi_sirjuku/models/hasil_tes_siswa.dart';

class RekomendasiJurusan {
  static final _minatCollection = FirebaseFirestore.instance.collection('Minat_Tabel');
  static final _bakatCollection = FirebaseFirestore.instance.collection('Bakat_Tabel');
  static final _nilaiCollection = FirebaseFirestore.instance.collection('Nilai_Tabel');
  static final _hasilCollection = FirebaseFirestore.instance.collection('HasilTes_Tabel');

  /// Fungsi proses algoritma Decision Tree
  static Future<Map<String, dynamic>> prosesAlgoritmaDecisionTree({
    required Minat minat,
    required Bakat bakat,
    required NilaiMapel nilai,
  }) async {
    final url = Uri.parse('http://10.0.2.2:8000/predict');
    // final url = Uri.parse('http://192.168.1.51:8000/predict');
    final body = {
      'minat': minat.getMinat(),
      'bakat': bakat.getBakat(),
      'nilai_matematika': nilai.getNilaiMatematika(),
      'nilai_biologi': nilai.getNilaiBiologi(),
      'nilai_fisika': nilai.getNilaiFisika(),
      'nilai_kimia': nilai.getNilaiKimia(),
      'nilai_bahasa_inggris': nilai.getNilaiBhsInggris(),
      'nilai_bahasa_indonesia': nilai.getNilaiBhsIndonesia(),
      'nilai_sejarah': nilai.getNilaiSejarah(),
      'nilai_ekonomi': nilai.getNilaiEkonomi(),
      'nilai_geografi': nilai.getNilaiGeografi(),
      'nilai_sosiologi': nilai.getNilaiSosiologi(),
      'nilai_pkn': nilai.getNilaiPKN(),
    };

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Gagal mengirim data ke server: ${response.statusCode}');
    }
  }

  /// Fungsi simpan hasil rekomendasi
  static Future<void> simpanHasilRekomendasi({
    required Minat minat,
    required Bakat bakat,
    required NilaiMapel nilai,
    required HasilTesSiswa hasil,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception('Siswa belum login');

    final uid = user.uid;

    // Simpan Minat
    await _minatCollection.add({
      'uid': uid,
      'minat': minat.getMinat(),
    });

    // Simpan Bakat
    await _bakatCollection.add({
      'uid': uid,
      'bakat': bakat.getBakat(),
    });

    // Simpan Nilai
    await _nilaiCollection.add({
      'uid': uid,
      'nilaiMatematika': nilai.getNilaiMatematika(),
      'nilaiBiologi': nilai.getNilaiBiologi(),
      'nilaiFisika': nilai.getNilaiFisika(),
      'nilaiKimia': nilai.getNilaiKimia(),
      'nilaiBhsIndo': nilai.getNilaiBhsIndonesia(),
      'nilaiBhsInggris': nilai.getNilaiBhsInggris(),
      'nilaiSejarah': nilai.getNilaiSejarah(),
      'nilaiEkonomi': nilai.getNilaiEkonomi(),
      'nilaiGeografi': nilai.getNilaiGeografi(),
      'nilaiSosiologi': nilai.getNilaiSosiologi(),
      'nilaiPkn': nilai.getNilaiPKN(),
    });

    // Simpan Hasil Rekomendasi
    await _hasilCollection.add({
      'uid': uid,
      'rekomendasiJurusan': hasil.getRekomendasiJurusan(),
      'tanggalTes': hasil.getTanggalTes(),
    });
  }
}
