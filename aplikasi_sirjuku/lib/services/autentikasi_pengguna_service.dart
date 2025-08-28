import 'package:aplikasi_sirjuku/auth/login_auth.dart';
import 'package:aplikasi_sirjuku/models/data_user.dart';
import 'package:aplikasi_sirjuku/utils/enkripsi_password.dart';
import 'package:aplikasi_sirjuku/utils/snackbar_helper.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:cloud_firestore/cloud_firestore.dart';

class AutentikasiPengguna {
  static final _auth = fb.FirebaseAuth.instance;
  static final _firestore = FirebaseFirestore.instance;

  static Future<void> registrasi({
    required BuildContext context,
    required String namaLengkap,
    required String email,
    required String password,
    required String konfirmasiPassword,
  }) async {
    if (namaLengkap.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        konfirmasiPassword.isEmpty) {
      SnackbarHelper.show(context, 'input tidak valid', isError: true);
      return;
    }

    if (!email.endsWith('@gmail.com')) {
      SnackbarHelper.show(context, 'input tidak valid', isError: true);
      return;
    }

    if (password != konfirmasiPassword) {
      SnackbarHelper.show(context, 'input tidak valid', isError: true);
      return;
    }

    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = userCredential.user;
      if (user != null) {
        final hashedPassword = EnkripsiPassword.hashPassword(password);

        final dataUser = {
          'namaLengkap': namaLengkap,
          'email': email,
          'password': hashedPassword,
          'role': 'siswaSMA',
        };

        await _firestore
            .collection('User_Tabel')
            .doc(user.uid)
            .set(dataUser);

        SnackbarHelper.show(context, 'berhasil', isError: false);
        Navigator.pop(context);
      }
    } on fb.FirebaseAuthException catch (e) {
      String msg = switch (e.code) {
        'email-already-in-use' => 'Email sudah terdaftar',
        'invalid-email' => 'Email tidak valid',
        'weak-password' => 'Password terlalu lemah',
        _ => e.message ?? 'Terjadi kesalahan',
      };
      SnackbarHelper.show(context, msg, isError: true);
    }
  }

  static Future<void> login({
    required BuildContext context,
    required String email,
    required String password,
    required Function(String role) onSuccess,
  }) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final uid = userCredential.user!.uid;
      final userDoc = await _firestore.collection('User_Tabel').doc(uid).get();

      if (userDoc.exists) {
        final userData = User.fromMap(userDoc.data()!);
        onSuccess(userData.role);
      } else {
        SnackbarHelper.show(context, 'Login gagal', isError: true);
      }
    } on fb.FirebaseAuthException catch (e) {
      String msg = switch (e.code) {
        'user-not-found' => 'Email tidak valid',
        'wrong-password' => 'Password salah',
        'invalid-email' => 'Email tidak valid',
        _ => 'Login gagal',
      };
      SnackbarHelper.show(context, msg, isError: true);
    }
  }

  static Future<Map<String, dynamic>> lupaPassword(String email) async {
    try {
      final query = await _firestore
          .collection('User_Tabel')
          .where('email', isEqualTo: email)
          .limit(1)
          .get();

      if (query.docs.isEmpty) {
        return {'success': false, 'message': 'Email tidak ditemukan'};
      }

      await _auth.sendPasswordResetEmail(email: email);
      return {'success': true, 'message': 'cek email Anda'};
    } catch (e) {
      return {
        'success': false,
        'message': 'Gagal reset password: ${e.toString()}',
      };
    }
  }

  static Future<void> logout(BuildContext context) async {
    await _auth.signOut();
    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginAuth()),
      );
    }
  }

  static Future<void> hapusAkun() async {
    final user = _auth.currentUser;
    if (user == null) throw Exception("Data tidak valid");

    final uid = user.uid;

    try {
      final userDoc = await _firestore.collection('User_Tabel').doc(uid).get();

      if (!userDoc.exists) throw Exception("Data tidak valid");

      final role = userDoc.data()?['role'];
      if (role != 'siswaSMA') {
        throw Exception("Hanya akun siswa yang bisa dihapus");
      }

      await _firestore.collection('User_Tabel').doc(uid).delete();

      final tabel = [
        'Minat_Tabel',
        'Bakat_Tabel',
        'HasilTes_Tabel',
        'Nilai_Tabel',
      ];

      for (var namaKoleksi in tabel) {
        final snapshot = await _firestore
            .collection(namaKoleksi)
            .where('uid', isEqualTo: uid)
            .get();

        final batch = _firestore.batch();
        for (final doc in snapshot.docs) {
          batch.delete(doc.reference);
        }
        if (snapshot.docs.isNotEmpty) await batch.commit();
      }

      await user.delete();
    } catch (e) {
      if (e is fb.FirebaseAuthException && e.code == 'requires-recent-login') {
        throw Exception(
          "(Session kadaluarsa) Silakan login kembali sebelum menghapus akun",
        );
      }
      throw Exception("Gagal menghapus akun: $e");
    }
  }
}
