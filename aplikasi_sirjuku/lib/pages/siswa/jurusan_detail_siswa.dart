import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:aplikasi_sirjuku/widgets/siswa/penjelasan_jurusan.dart';

class JurusanDetail extends StatelessWidget {
  final String documentId;

  const JurusanDetail({super.key, required this.documentId});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DocumentSnapshot>(
      future: FirebaseFirestore.instance
          .collection('Jurusan_Tabel')
          .doc(documentId)
          .get(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (!snapshot.hasData || !snapshot.data!.exists) {
          return const Scaffold(
            body: Center(child: Text('Data jurusan tidak ditemukan')),
          );
        }

        final data = snapshot.data!.data() as Map<String, dynamic>;
        return PenjelasanJurusan.tampilkanPenjelasan(
          namaJurusan: data['namaJurusan'] ?? 'Detail Jurusan',
          deskripsi: data['deskripsiJurusan'] ?? 'Deskripsi tidak tersedia.',
          gambarBase64: data['gambarJurusan'] ?? '',
        );
      },
    );
  }
}
