import 'package:flutter/material.dart';
import 'pages/beranda_page.dart';
import 'pages/halaman_dua.dart';
import 'pages/notification_page.dart';
import 'pages/profil_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    BerandaPage(),
    HalamanDua(),
    NotificationPage(),
    ProfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final shortestSide = media.size.shortestSide;

    final double navHeight =
        (shortestSide * 0.18).clamp(60.0, 80.0);
    final double iconSize =
        (shortestSide * 0.07).clamp(22.0, 30.0);

    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(
          media.size.width * 0.04,
          0,
          media.size.width * 0.04,
          media.size.height * 0.02,
        ),
        child: Container(
          height: navHeight,
          decoration: BoxDecoration(
            color: const Color(0xFF2CA6A4),
            borderRadius: BorderRadius.circular(navHeight / 4),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navIcon(Icons.home, 0, iconSize),
              _navIcon(Icons.search, 1, iconSize),
              _navIcon(Icons.notifications_rounded, 2, iconSize),
              _navIcon(Icons.person, 3, iconSize),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navIcon(IconData icon, int index, double iconSize) {
    final bool isActive = _currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isActive
              ? const Color.fromARGB(255, 255, 255, 255).withOpacity(0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(13),
        ),
        child: AnimatedScale(
          scale: isActive ? 1.2 : 1.0,
          duration: const Duration(milliseconds: 250),
          child: Icon(
            icon,
            size: iconSize,
            color: isActive ? const Color.fromARGB(255, 255, 255, 255): const Color.fromARGB(255, 236, 236, 236),
          ),
        ),
      ),
    );
  }
}
