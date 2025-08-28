import 'package:flutter/material.dart';
import 'package:aplikasi_sirjuku/pages/siswa/home_siswa.dart';
import 'package:aplikasi_sirjuku/pages/siswa/profil_siswa.dart';
import 'package:aplikasi_sirjuku/pages/siswa/test_form_siswa.dart';

class BottomNavController extends StatefulWidget {
  final int currentIndex;

  const BottomNavController({Key? key, required this.currentIndex})
      : super(key: key);

  @override
  State<BottomNavController> createState() => _BottomNavControllerState();
}

class _BottomNavControllerState extends State<BottomNavController> {
  late int _selectedIndex;
  late PageController _pageController;

  final List<Widget> _pages = [
    FormTestSiswa(),
    const HomeSiswa(),
    const ProfilSiswa(),
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.currentIndex;
    _pageController = PageController(initialPage: _selectedIndex);
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        children: _pages,
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        physics: const NeverScrollableScrollPhysics(), // swipe dinonaktifkan agar hanya pakai bottom nav
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.black,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_turned_in),
            label: 'Tes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
