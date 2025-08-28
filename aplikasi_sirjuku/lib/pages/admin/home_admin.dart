import 'dart:convert';
import 'package:aplikasi_sirjuku/pages/admin/edit_jurusan.dart';
import 'package:aplikasi_sirjuku/pages/admin/tambah_jurusan.dart';
import 'package:aplikasi_sirjuku/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:aplikasi_sirjuku/models/data_jurusan.dart';
import 'package:aplikasi_sirjuku/pages/admin/lihat_jurusan.dart';
import 'package:aplikasi_sirjuku/services/admin/kelola_jurusan_service.dart';

class HomeAdmin extends StatefulWidget {
  const HomeAdmin({super.key});

  @override
  State<HomeAdmin> createState() => _HomeAdminState();
}

class _HomeAdminState extends State<HomeAdmin> {
  List<Jurusan> _listJurusan = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadJurusan();
  }

  Future<void> _loadJurusan() async {
    final data = await KelolaJurusan.getJurusan();
    setState(() {
      _listJurusan = data;
      _isLoading = false;
    });
  }

  void _bukaTambahJurusan() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const TambahJurusan()),
    );
    _loadJurusan();
  }

  void _bukaEditJurusan(Jurusan jurusan) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EditJurusan(jurusan: jurusan)),
    );
    _loadJurusan();
  }

  void _lihatJurusan(Jurusan jurusan) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => LihatJurusan(jurusanId: jurusan.id)),
    );
  }

  Future<void> _tampilkanDialogKonfirmasi(
    BuildContext context,
    Jurusan jurusan,
  ) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Konfirmasi Penghapusan'),
          content: Text('Hapus jurusan ${jurusan.namaJurusan}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                'Batal',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: TextButton.styleFrom(backgroundColor: Colors.orange),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _hapusJurusan(jurusan.id);
              },
              child: const Text(
                'Ya',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: TextButton.styleFrom(backgroundColor: Colors.red),
            ),
          ],
        );
      },
    );
  }

  Future<void> _hapusJurusan(String id) async {
    final result = await KelolaJurusan.hapusJurusan(id);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result['message'] ?? 'Berhasil'),
        backgroundColor: result['success'] == true ? Colors.green : Colors.red,
      ),
    );
    if (result['success'] == true) _loadJurusan();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF007BFF),
      appBar: CustomAppBar(title: 'SIRJUKU'),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        onPressed: _bukaTambahJurusan,
        child: const Icon(Icons.add, color: Color(0xFF007BFF), size: 30),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),
              child: GridView.builder(
                itemCount: _listJurusan.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 3 / 2.8,
                ),
                itemBuilder: (context, index) {
                  final jurusan = _listJurusan[index];
                  return InkWell(
                    onTap: () => _lihatJurusan(jurusan),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF007BFF),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                color: Colors
                                    .white,
                                child: Image.memory(
                                  base64Decode(jurusan.gambarBase64),
                                  fit: BoxFit.contain,
                                  width: double.infinity,
                                  errorBuilder: (_, __, ___) =>
                                      const Icon(Icons.broken_image, size: 48),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            jurusan.namaJurusan,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Poppins',
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.white,
                                ),
                                onPressed: () => _bukaEditJurusan(jurusan),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () => _tampilkanDialogKonfirmasi(
                                  context,
                                  jurusan,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
