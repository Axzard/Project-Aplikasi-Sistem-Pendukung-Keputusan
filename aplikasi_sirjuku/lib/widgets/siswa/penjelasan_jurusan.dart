import 'dart:convert';
import 'package:flutter/material.dart';

class PenjelasanJurusan {
  static Widget tampilkanPenjelasan({
    required String namaJurusan,
    required String deskripsi,
    required String gambarBase64,
  }) {
    return Scaffold(
      appBar: AppBar(
        title: Text(namaJurusan, style: const TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF007BFF),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (gambarBase64.isNotEmpty)
              AspectRatio(
                aspectRatio: 16 / 9,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(
                    base64Decode(gambarBase64.split(',').last),
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.broken_image, size: 48, color: Colors.grey);
                    },
                  ),
                ),
              )
            else
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(child: Icon(Icons.image_not_supported, size: 48)),
              ),
            const SizedBox(height: 20),
            const Text(
              "Deskripsi Jurusan:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              deskripsi,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}
