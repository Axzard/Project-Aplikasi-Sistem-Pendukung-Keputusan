import 'package:flutter/material.dart';
import 'package:aplikasi_sirjuku/widgets/siswa/bottom_nav_controller.dart';

class TesSiswa {
  static void mulaiTes(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BottomNavController(currentIndex: 0),
      ),
    );
  }
}
