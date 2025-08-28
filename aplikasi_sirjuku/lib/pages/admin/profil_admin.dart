import 'package:aplikasi_sirjuku/services/autentikasi_pengguna_service.dart';
import 'package:aplikasi_sirjuku/services/lihat_profil_service.dart';
import 'package:aplikasi_sirjuku/widgets/confirmation_dialog.dart';
import 'package:aplikasi_sirjuku/widgets/custom_appbar.dart';
import 'package:aplikasi_sirjuku/widgets/profile_display_field.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfilAdmin extends StatelessWidget {
  const ProfilAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final photoUrl = user?.photoURL;
    final email = user?.email ?? '-';

    return Scaffold(
      backgroundColor: const Color(0xFF007BFF),
      appBar: CustomAppBar(title: 'SIRJUKU'),
      body: FutureBuilder<Map<String, dynamic>?>(
        future: Profil.lihatProfil(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data;
          final namaLengkap = data?['namaLengkap'] ?? '-';

          return Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
            ),
            child: Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 120),
                  child: Column(
                    children: [
                      const SizedBox(height: 30),
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.black12,
                        backgroundImage: photoUrl != null
                            ? NetworkImage(photoUrl)
                            : null,
                        child: photoUrl == null
                            ? const Icon(
                                Icons.person,
                                size: 60,
                                color: Colors.black54,
                              )
                            : null,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Profil',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Column(
                          children: [
                            ProfileDisplayField(
                              label: 'nama',
                              value: namaLengkap,
                            ),
                            const SizedBox(height: 16),
                            ProfileDisplayField(label: 'email', value: email),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
                SafeArea(
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 20, bottom: 12),
                      child: ElevatedButton.icon(
                        onPressed: () {
                          showConfirmationDialog(
                            context: context,
                            title: 'Konfirmasi Keluar',
                            content: 'Anda yakin ingin keluar?',
                            onConfirm: () async {
                              await AutentikasiPengguna.logout(context);
                            },
                          );
                        },
                        icon: const Icon(Icons.logout,color: Colors.white),
                        label: const Text(
                          'Logout',
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          textStyle: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
