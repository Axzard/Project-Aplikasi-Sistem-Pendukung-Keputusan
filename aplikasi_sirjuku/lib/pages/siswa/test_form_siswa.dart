import 'package:aplikasi_sirjuku/models/bakat.dart';
import 'package:aplikasi_sirjuku/models/hasil_tes_siswa.dart';
import 'package:aplikasi_sirjuku/models/minat.dart';
import 'package:aplikasi_sirjuku/models/nilai_mapel.dart';
import 'package:aplikasi_sirjuku/pages/siswa/result_siswa.dart';
import 'package:aplikasi_sirjuku/pages/siswa/riwayat_siswa.dart';
import 'package:aplikasi_sirjuku/services/siswa/rekomendasi_jurusan.dart';
import 'package:aplikasi_sirjuku/widgets/custom_appbar.dart';
import 'package:aplikasi_sirjuku/widgets/siswa/form_fields.dart';
import 'package:flutter/material.dart';

class FormTestSiswa extends StatefulWidget {
  get index => null;

  @override
  _FormTestSiswaState createState() => _FormTestSiswaState();
}

class _FormTestSiswaState extends State<FormTestSiswa> {
  String? selectedMinat;
  String? selectedBakat;

  final TextEditingController matematikaCtrl = TextEditingController();
  final TextEditingController biologiCtrl = TextEditingController();
  final TextEditingController fisikaCtrl = TextEditingController();
  final TextEditingController kimiaCtrl = TextEditingController();
  final TextEditingController bIndoCtrl = TextEditingController();
  final TextEditingController bInggrisCtrl = TextEditingController();
  final TextEditingController sejarahCtrl = TextEditingController();
  final TextEditingController ekonomiCtrl = TextEditingController();
  final TextEditingController geografiCtrl = TextEditingController();
  final TextEditingController sosiologiCtrl = TextEditingController();
  final TextEditingController pknCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF007BFF),
      appBar: CustomAppBar(title: 'SIRJUKU'),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF007BFF),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => RiwayatSiswa()),
          );
        },
        child: const Icon(Icons.history, color: Colors.white),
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
        child: Column(
          children: [
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      "Siswa masukkan Nilai Akademik:\nSeperti nilai rapor atau nilai ujian, digunakan untuk mengetahui kemampuan akademik pengguna.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18, color: Colors.black87),
                    ),
                    const SizedBox(height: 20),

                    buildDropdownField(
                      label: "Pilih Minat",
                      value: selectedMinat,
                      items: [
                        'Ekonomi',
                        'Komputer',
                        'Bisnis',
                        'Teknik',
                        'Sosial',
                        'Sains',
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedMinat = value;
                        });
                      },
                    ),

                    buildDropdownField(
                      label: "Pilih Bakat",
                      value: selectedBakat,
                      items: [
                        'Visual',
                        'Verbal',
                        'Kreatif',
                        'Analitis',
                        'Logika',
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedBakat = value;
                        });
                      },
                    ),

                    const SizedBox(height: 20),
                    const Divider(
                      thickness: 2,
                      indent: 100,
                      endIndent: 100,
                      color: Color(0xFF007BFF),
                    ),
                    const SizedBox(height: 10),
                    buildNumberField(matematikaCtrl, "Nilai Matematika"),
                    buildNumberField(biologiCtrl, "Nilai Biologi"),
                    buildNumberField(fisikaCtrl, "Nilai Fisika"),
                    buildNumberField(kimiaCtrl, "Nilai Kimia"),
                    buildNumberField(bIndoCtrl, "Nilai Bahasa Indonesia"),
                    buildNumberField(bInggrisCtrl, "Nilai Bahasa Inggris"),
                    buildNumberField(sejarahCtrl, "Nilai Sejarah"),
                    buildNumberField(ekonomiCtrl, "Nilai Ekonomi"),
                    buildNumberField(geografiCtrl, "Nilai Geografi"),
                    buildNumberField(sosiologiCtrl, "Nilai Sosiologi"),
                    buildNumberField(pknCtrl, "Nilai PKN"),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () async {
                        try {
                          final nilaiMapText = {
                            'matematika': matematikaCtrl.text,
                            'biologi': biologiCtrl.text,
                            'fisika': fisikaCtrl.text,
                            'kimia': kimiaCtrl.text,
                            'bahasa indonesia': bIndoCtrl.text,
                            'bahasa inggris': bInggrisCtrl.text,
                            'sejarah': sejarahCtrl.text,
                            'ekonomi': ekonomiCtrl.text,
                            'geografi': geografiCtrl.text,
                            'sosiologi': sosiologiCtrl.text,
                            'pkn': pknCtrl.text,
                          };

                          if (nilaiMapText.values.any(
                                (v) => v.trim().isEmpty,
                              ) ||
                              selectedMinat == null ||
                              selectedBakat == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("data tidak valid"),
                                backgroundColor: Colors.red,
                                duration: Duration(seconds: 3),
                              ),
                            );
                            return;
                          }

                          final nilaiMap = <String, int>{};
                          bool nilaiTidakValid = false;
                          nilaiMapText.forEach((key, value) {
                            final parsed = int.tryParse(value);
                            if (parsed == null || parsed < 0 || parsed > 100) {
                              nilaiTidakValid = true;
                            } else {
                              nilaiMap[key] = parsed;
                            }
                          });

                          if (nilaiTidakValid) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Nilai harus antara 0-100"),
                                backgroundColor: Colors.red,
                                duration: Duration(seconds: 3),
                              ),
                            );
                            return;
                          }

                          // Buat objek model
                          final minat = Minat(minat: selectedMinat!);
                          final bakat = Bakat(bakat: selectedBakat!);
                          final nilaiMapel = NilaiMapel(
                            matematika: nilaiMap['matematika'] ?? 0,
                            biologi: nilaiMap['biologi'] ?? 0,
                            fisika: nilaiMap['fisika'] ?? 0,
                            kimia: nilaiMap['kimia'] ?? 0,
                            bahasaInggris: nilaiMap['bahasa inggris'] ?? 0,
                            bahasaIndonesia: nilaiMap['bahasa indonesia'] ?? 0,
                            sejarah: nilaiMap['sejarah'] ?? 0,
                            ekonomi: nilaiMap['ekonomi'] ?? 0,
                            geografi: nilaiMap['geografi'] ?? 0,
                            pkn: nilaiMap['pkn'] ?? 0,
                            sosiologi: nilaiMap['sosiologi'] ?? 0,
                          );

                          final hasil =
                              await RekomendasiJurusan.prosesAlgoritmaDecisionTree(
                                minat: minat,
                                bakat: bakat,
                                nilai: nilaiMapel,
                              );

                          final rekomendasiJurusan =
                              hasil['rekomendasi']['jurusan'];

                          final hasilTes = HasilTesSiswa(
                            tanggalTes: DateTime.now(),
                            rekomendasiJurusan: rekomendasiJurusan,
                          );

                          await RekomendasiJurusan.simpanHasilRekomendasi(
                            minat: minat,
                            bakat: bakat,
                            nilai: nilaiMapel,
                            hasil: hasilTes,
                          );

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ResultSiswa(
                                minat: minat,
                                bakat: bakat,
                                nilaiMapel: nilaiMapel,
                                hasilTes: hasilTes,
                              ),
                            ),
                          );
                        } catch (e) {
                          print("Error: $e");
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Gagal menyimpan data'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF007BFF),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text("Mulai"),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
