import 'package:flutter/material.dart';
import 'package:aplikasi_sirjuku/pages/admin/home_admin.dart';
import 'package:aplikasi_sirjuku/pages/admin/profil_admin.dart';

class BottomNavControllerAdmin extends StatefulWidget {
  final int currentIndex;
  const BottomNavControllerAdmin({super.key, this.currentIndex = 0});

  @override
  State<BottomNavControllerAdmin> createState() =>
      _BottomNavControllerAdminState();
}

class _BottomNavControllerAdminState extends State<BottomNavControllerAdmin> {
  late int _selectedIndex;
  late PageController _pageController;

  final List<Widget> _pages = const [
    HomeAdmin(),
    ProfilAdmin(),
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
        physics: const NeverScrollableScrollPhysics(), // nonaktifkan swipe gesture
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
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
