import 'package:flutter/material.dart';
import 'package:aplikasi_sirjuku/models/minat.dart';
import 'package:aplikasi_sirjuku/models/bakat.dart';
import 'package:aplikasi_sirjuku/models/nilai_mapel.dart';
import 'package:aplikasi_sirjuku/models/hasil_tes_siswa.dart';

class ResultSiswa extends StatefulWidget {
  final Minat minat;
  final Bakat bakat;
  final NilaiMapel nilaiMapel;
  final HasilTesSiswa hasilTes;

  const ResultSiswa({
    Key? key,
    required this.minat,
    required this.bakat,
    required this.nilaiMapel,
    required this.hasilTes,
  }) : super(key: key);

  @override
  State<ResultSiswa> createState() => _ResultSiswaState();
}

class _ResultSiswaState extends State<ResultSiswa> {
  bool sudahBalikDariRiwayat = false;

  @override
  Widget build(BuildContext context) {
    final tanggalTesFormatted =
        "Tgl.${widget.hasilTes.tanggalTes.day.toString().padLeft(2, '0')}-${widget.hasilTes.tanggalTes.month.toString().padLeft(2, '0')}-${widget.hasilTes.tanggalTes.year}";

    return Scaffold(
      backgroundColor: const Color(0xFF007BFF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF007BFF),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'SIRJUKU',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 32),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tanggal Tes
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                  decoration: BoxDecoration(
                    color: const Color(0xFF007BFF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    tanggalTesFormatted,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildText("Minat", widget.minat.minat),
              _buildText("Bakat", widget.bakat.bakat),

              _buildText("Nilai Matematika", widget.nilaiMapel.matematika.toString()),
              _buildText("Nilai Biologi", widget.nilaiMapel.biologi.toString()),
              _buildText("Nilai Fisika", widget.nilaiMapel.fisika.toString()),
              _buildText("Nilai Kimia", widget.nilaiMapel.kimia.toString()),
              _buildText("Nilai Bahasa Indonesia", widget.nilaiMapel.bahasaIndonesia.toString()),
              _buildText("Nilai Bahasa Inggris", widget.nilaiMapel.bahasaInggris.toString()),
              _buildText("Nilai Sejarah", widget.nilaiMapel.sejarah.toString()),
              _buildText("Nilai Ekonomi", widget.nilaiMapel.ekonomi.toString()),
              _buildText("Nilai Geografi", widget.nilaiMapel.geografi.toString()),
              _buildText("Nilai Sosiologi", widget.nilaiMapel.sosiologi.toString()),
              _buildText("Nilai PKN", widget.nilaiMapel.pkn.toString()),

              const SizedBox(height: 12),
              const Center(
                child: Text(
                  "Berdasarkan hasil nilai dan minat bakat yang anda berikan, "
                  "sistem merekomendasikan jurusan yang sesuai adalah:",
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 12),

              Card(
                color: const Color(0xFF007BFF),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        widget.hasilTes.rekomendasiJurusan,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: Column(
                  children: [
                    const Text(
                      "Silahkan cari di internet tentang jurusan yang telah direkomendasikan.",
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildText(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12)),
          TextField(
            controller: TextEditingController(text: value),
            readOnly: true,
            decoration: const InputDecoration(
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.black),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
