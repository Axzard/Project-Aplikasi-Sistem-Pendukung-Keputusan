import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../models/minat.dart';
import '../../models/bakat.dart';
import '../../models/nilai_mapel.dart';
import '../../models/hasil_tes_siswa.dart';

class RiwayatTes {
  static Future<List<({Minat minat, Bakat bakat, NilaiMapel nilai, HasilTesSiswa hasil})>> lihatRiwayat() async {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) throw Exception("Siswa belum login");
  final uid = user.uid;

  // Ambil data dari Firestore
  final hasilSnapshot = await FirebaseFirestore.instance
      .collection('HasilTes_Tabel')
      .where('uid', isEqualTo: uid)
      .get();

  List<({Minat minat, Bakat bakat, NilaiMapel nilai, HasilTesSiswa hasil})> hasilList = [];

  for (var doc in hasilSnapshot.docs) {
    final hasilData = doc.data();
    final hasil = HasilTesSiswa(
      tanggalTes: (hasilData['tanggal_Tes'] as Timestamp).toDate(),
      rekomendasiJurusan: hasilData['rekomendasi_Jurusan'] ?? '',
    );

    final minatSnapshot = await FirebaseFirestore.instance
        .collection('Minat_Tabel')
        .where('uid', isEqualTo: uid)
        .limit(1)
        .get();
    final minat = Minat(minat: minatSnapshot.docs.first.data()['minat'] ?? '');

    final bakatSnapshot = await FirebaseFirestore.instance
        .collection('Bakat_Tabel')
        .where('uid', isEqualTo: uid)
        .limit(1)
        .get();
    final bakat = Bakat(bakat: bakatSnapshot.docs.first.data()['bakat'] ?? '');

    final nilaiSnapshot = await FirebaseFirestore.instance
        .collection('Nilai_Tabel')
        .where('uid', isEqualTo: uid)
        .limit(1)
        .get();
    final n = nilaiSnapshot.docs.first.data();
    final nilai = NilaiMapel(
      matematika: n['nilaiMatematika'] ?? 0,
      biologi: n['nilaiBiologi'] ?? 0,
      fisika: n['nilaiFisika'] ?? 0,
      kimia: n['nilaiKimia'] ?? 0,
      bahasaIndonesia: n['nilaiBhsIndo'] ?? 0,
      bahasaInggris: n['nilaiBhsInggris'] ?? 0,
      sejarah: n['nilaiSejarah'] ?? 0,
      ekonomi: n['nilaiEkonomi'] ?? 0,
      geografi: n['nilaiGeografi'] ?? 0,
      sosiologi: n['nilaiSosiologi'] ?? 0,
      pkn: n['nilaiPkn'] ?? 0,
    );

    hasilList.add((minat: minat, bakat: bakat, nilai: nilai, hasil: hasil));
  }

  return hasilList;
}
}