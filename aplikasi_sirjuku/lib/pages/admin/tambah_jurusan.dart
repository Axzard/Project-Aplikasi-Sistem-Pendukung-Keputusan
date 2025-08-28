import 'dart:io';
import 'package:aplikasi_sirjuku/utils/image_helper.dart';
import 'package:flutter/material.dart';
import 'package:aplikasi_sirjuku/models/data_jurusan.dart';
import 'package:aplikasi_sirjuku/services/admin/kelola_jurusan_service.dart';

class TambahJurusan extends StatefulWidget {
  const TambahJurusan({super.key});

  @override
  State<TambahJurusan> createState() => _TambahJurusanState();
}

class _TambahJurusanState extends State<TambahJurusan> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _deskripsiController = TextEditingController();

  File? _imageFile;

  void _pickImage() async {
    final picked = await KelolaJurusan.uploadGambarJurusan();
    if (picked != null) {
      final compressed = await ImageUtils.compressImage(picked);
      setState(() {
        _imageFile = compressed ?? picked;
      });
    }
  }

  void _simpan() async {
    if (_formKey.currentState!.validate()) {
      if (_imageFile == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Silakan pilih gambar jurusan terlebih dahulu"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final compressed = await ImageUtils.compressImage(_imageFile!);
      final base64Image = await ImageUtils.fileToBase64(
        compressed ?? _imageFile!,
      );

      final jurusan = Jurusan(
        id: '',
        namaJurusan: _namaController.text,
        deskripsiJurusan: _deskripsiController.text,
        gambarBase64: base64Image,
      );

      final result = await KelolaJurusan.tambahJurusan(jurusan);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result['message']),
          backgroundColor: result['success'] ? Colors.green : Colors.red,
        ),
      );

      if (result['success']) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF007BFF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF007BFF),
        elevation: 0,
        title: const Text(
          'Tambah Jurusan',
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _namaController,
                        decoration: const InputDecoration(
                          labelText: 'Nama Jurusan',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                            value!.isEmpty ? 'Wajib diisi' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _deskripsiController,
                        decoration: const InputDecoration(
                          labelText: 'Deskripsi',
                          border: OutlineInputBorder(),
                        ),
                        maxLines: 4,
                        validator: (value) =>
                            value!.isEmpty ? 'Wajib diisi' : null,
                      ),
                      const SizedBox(height: 16),
                      GestureDetector(
                        onTap: _pickImage,
                        child: Container(
                          height: 400,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: _imageFile != null
                                ? Image.file(
                                    _imageFile!,
                                    width: double.infinity,
                                    height: 200,
                                    fit: BoxFit.cover,
                                  )
                                : const Center(
                                    child: Text("Tap untuk pilih gambar"),
                                  ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),
                      Center(
                        child: SizedBox(
                          width: 180,
                          height: 45,
                          child: ElevatedButton(
                            onPressed: _simpan,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF007BFF),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Simpan',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
