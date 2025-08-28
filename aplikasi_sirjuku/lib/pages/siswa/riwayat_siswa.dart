import 'package:flutter/material.dart';
import 'package:aplikasi_sirjuku/models/minat.dart';
import 'package:aplikasi_sirjuku/models/bakat.dart';
import 'package:aplikasi_sirjuku/models/nilai_mapel.dart';
import 'package:aplikasi_sirjuku/models/hasil_tes_siswa.dart';
import 'package:aplikasi_sirjuku/services/siswa/riwayat_service.dart';

class RiwayatSiswa extends StatefulWidget {
  const RiwayatSiswa({super.key});

  @override
  State<RiwayatSiswa> createState() => _RiwayatSiswaState();
}

class _RiwayatSiswaState extends State<RiwayatSiswa> {
  late Future<List<({Minat minat, Bakat bakat, NilaiMapel nilai, HasilTesSiswa hasil})>> _riwayatFuture;

  @override
  void initState() {
    super.initState();
    _riwayatFuture = RiwayatTes.lihatRiwayat();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF007BFF),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),
              child: FutureBuilder<List<({Minat minat, Bakat bakat, NilaiMapel nilai, HasilTesSiswa hasil})>>(
                future: _riwayatFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('Belum ada riwayat'));
                  }

                  final riwayat = snapshot.data!;
                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: riwayat.length,
                    itemBuilder: (context, index) {
                      final r = riwayat[index];
                      final tanggal = _formatTanggal(r.hasil.tanggalTes);

                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 3,
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ExpansionTile(
                          tilePadding: const EdgeInsets.symmetric(horizontal: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Riwayat Tes ${index + 1}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                              const SizedBox(height: 4),
                              Text(tanggal, style: const TextStyle(fontSize: 18, color: Colors.black54)),
                            ],
                          ),
                          trailing: const Text("Lihat Detail", style: TextStyle(fontSize: 18, color: Colors.blue, fontWeight: FontWeight.w600)),
                          childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          children: [
                            _infoRow("Tanggal Tes", tanggal),
                            _infoRow("Minat", r.minat.minat),
                            _infoRow("Bakat", r.bakat.bakat),
                            _infoRow("Rekomendasi", r.hasil.rekomendasiJurusan),
                            const SizedBox(height: 6),
                            const Text("Nilai Mapel:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                            const SizedBox(height: 4),
                            ..._mapelNilai(r.nilai),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 50, left: 16, right: 16, bottom: 20),
      width: double.infinity,
      color: const Color(0xFF007BFF),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Text('RIWAYAT', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
          Positioned(
            left: 0,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 26),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$label: ", style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.black87, fontSize: 18)),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 18))),
        ],
      ),
    );
  }

  List<Widget> _mapelNilai(NilaiMapel n) {
    final nilaiMap = {
      "Matematika": n.matematika,
      "Biologi": n.biologi,
      "Fisika": n.fisika,
      "Kimia": n.kimia,
      "Bahasa Indonesia": n.bahasaIndonesia,
      "Bahasa Inggris": n.bahasaInggris,
      "Sejarah": n.sejarah,
      "Ekonomi": n.ekonomi,
      "Geografi": n.geografi,
      "Sosiologi": n.sosiologi,
      "PKN": n.pkn,
    };
    return nilaiMap.entries
        .map((e) => _infoRow(e.key, e.value.toString()))
        .toList();
  }

  String _formatTanggal(DateTime tanggal) {
    return "${tanggal.day.toString().padLeft(2, '0')}-${tanggal.month.toString().padLeft(2, '0')}-${tanggal.year}";
  }
}
