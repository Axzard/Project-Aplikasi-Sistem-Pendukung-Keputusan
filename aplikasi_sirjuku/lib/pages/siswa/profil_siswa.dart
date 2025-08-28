import 'package:aplikasi_sirjuku/auth/login_auth.dart';
import 'package:aplikasi_sirjuku/services/autentikasi_pengguna_service.dart';
import 'package:aplikasi_sirjuku/services/lihat_profil_service.dart';
import 'package:aplikasi_sirjuku/widgets/confirmation_dialog.dart';
import 'package:aplikasi_sirjuku/widgets/custom_appbar.dart';
import 'package:aplikasi_sirjuku/widgets/profile_display_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ProfilSiswa extends StatelessWidget {
  const ProfilSiswa({super.key});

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
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(32),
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
                        ProfileDisplayField(
                          label: 'nama',
                          value: namaLengkap,
                        ),
                        const SizedBox(height: 16),
                        ProfileDisplayField(label: 'email', value: email),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Tombol Hapus Akun
                      ElevatedButton.icon(
                        onPressed: () async {
                          final konfirmasi = await showDialog<bool>(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text("Konfirmasi"),
                              content: const Text(
                                "Apakah kamu yakin ingin menghapus akun ini secara permanen?",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: const Text("Batal",
                                  style: TextStyle(color: Colors.black,fontSize: 16),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: const Text(
                                    "Ya",
                                    style: TextStyle(color: Colors.red,fontSize: 16),
                                  ),
                                ),
                              ],
                            ),
                          );

                          if (konfirmasi != true) return;

                          try {
                            await AutentikasiPengguna.hapusAkun();

                            if (context.mounted) {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(builder: (_) => LoginAuth()),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Akun berhasil dihapus"),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            }
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "Gagal menghapus akun: ${e.toString()}",
                                  ),
                                ),
                              );
                            }
                          }
                        },
                        icon: const Icon(Icons.delete),
                        label: const Text("Hapus Akun"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                      // Tombol Logout
                      ElevatedButton.icon(
                        onPressed: () {
                          showConfirmationDialog(
                            context: context,
                            title: 'konfirmasi keluar',
                            content: 'Anda yakin ingin keluar?',
                            onConfirm: () async {
                              await AutentikasiPengguna.logout(context);
                            },
                          );
                        },
                        icon: const Icon(Icons.logout),
                        label: const Text('Logout'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                    ],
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
