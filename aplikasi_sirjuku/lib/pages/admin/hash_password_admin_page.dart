import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:aplikasi_sirjuku/utils/enkripsi_password.dart';

class HashPasswordAdminPage extends StatefulWidget {
  const HashPasswordAdminPage({super.key});

  @override
  State<HashPasswordAdminPage> createState() => _HashPasswordAdminPageState();
}

class _HashPasswordAdminPageState extends State<HashPasswordAdminPage> {
  final TextEditingController _emailController = TextEditingController();
  String? _statusMessage;
  String? _oldPassword;
  String? _hashedPassword;

  Future<void> _convertPasswordToHash() async {
    final email = _emailController.text.trim();

    if (email.isEmpty) {
      setState(() {
        _statusMessage = 'Email tidak boleh kosong.';
      });
      return;
    }

    try {
      final query = await FirebaseFirestore.instance
          .collection('User_Tabel')
          .where('email', isEqualTo: email)
          .limit(1)
          .get();

      if (query.docs.isEmpty) {
        setState(() {
          _statusMessage = 'Data admin tidak ditemukan di Firestore.';
        });
        return;
      }

      final doc = query.docs.first;
      final docId = doc.id;
      final data = doc.data();
      final currentPassword = data['password'];

      // Cek apakah password sudah hash (panjang SHA-256 adalah 64 karakter heksadesimal)
      if (currentPassword is String && currentPassword.length == 64 && !currentPassword.contains(' ')) {
        setState(() {
          _statusMessage = 'Password sudah terenkripsi.';
          _oldPassword = currentPassword;
        });
        return;
      }

      final hashed = EnkripsiPassword.hashPassword(currentPassword);

      await FirebaseFirestore.instance
          .collection('User_Tabel')
          .doc(docId)
          .update({'password': hashed});

      setState(() {
        _statusMessage = 'Password berhasil diubah menjadi hash.';
        _oldPassword = currentPassword;
        _hashedPassword = hashed;
      });
    } catch (e) {
      setState(() {
        _statusMessage = 'Gagal mengubah password: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Enkripsi Password Admin')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email Admin (yang ada di Firestore)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _convertPasswordToHash,
              child: const Text('Hash Password yang Sudah Ada'),
            ),
            const SizedBox(height: 24),
            if (_oldPassword != null)
              Text('🔓 Password Lama:\n$_oldPassword\n', style: const TextStyle(fontSize: 14)),
            if (_hashedPassword != null)
              Text('🔐 Password Hashed:\n$_hashedPassword\n', style: const TextStyle(fontSize: 14)),
            if (_statusMessage != null)
              Text(
                _statusMessage!,
                style: TextStyle(
                  color: _statusMessage!.contains('berhasil') ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
