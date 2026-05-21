import 'package:flutter/material.dart';
import 'package:pegawai/view/MenuKopi/MenuKopi.dart';
import 'package:pegawai/view/pesanan/Order.dart';
import 'package:pegawai/view/setting/setting.dart';

class Navigation extends StatefulWidget {
  final int index;
  const Navigation(this.index, {Key? key}) : super(key: key);

  @override
  State<Navigation> createState() => _NavigationState();
}

class _NavigationState extends State<Navigation> {
  late int selectedIndex = widget.index;

  final List<Widget> _pages = [
    MenuKopi(),
    Order(),
    Setting(),
  ];

  final List<String> _pagesTitles = [
    "Menu Kopi",
    "Pesanan",
    "Setting",
  ];

  final List<Color> gradientGreenStarbucks = [
    const Color(0xFF00704A),
    const Color(0xFF00A86B),
  ];

  void _onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: gradientGreenStarbucks,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 4,
        title: Text(_pagesTitles[selectedIndex]),
        titleTextStyle: const TextStyle(
          color: Color.fromARGB(255, 255, 255, 255),
          fontWeight: FontWeight.bold,
          fontSize: 30,
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
      ),
      body: _pages[selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientGreenStarbucks,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.local_cafe),
              label: "Menu Kopi",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.storefront),
              label: "Pesanan",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "Setting",
            ),
          ],
          currentIndex: selectedIndex,
          selectedItemColor: Colors.white,
          unselectedItemColor: const Color.fromARGB(179, 198, 251, 222),
          backgroundColor: Colors.transparent, // Transparan agar mengikuti gradasi
          onTap: _onItemTapped,
          elevation: 0, // Hilangkan shadow di bawah BottomNavigationBar
        ),
      ),
    );
  }
}
