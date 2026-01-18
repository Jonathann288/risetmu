import 'package:flutter/material.dart';
import 'package:risetmu/pages/login_page.dart';
import 'package:risetmu/pages/signup_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'navigation_page.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      home: const InitialPage(),
    );
  }
}

class InitialPage extends StatefulWidget {
  const InitialPage({super.key});

  @override
  State<InitialPage> createState() => _InitialPageState();
}

class _InitialPageState extends State<InitialPage> {
  bool _isChecking = true;

  @override
  void initState() {
    super.initState();
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    // Beri sedikit delay untuk animasi
    await Future.delayed(const Duration(milliseconds: 800));

    final prefs = await SharedPreferences.getInstance();

    // 🔥 INI YANG SALAH: Anda pakai 'isLogin' tapi LoginPage pakai 'isLoggedIn'
    // 🔥 PERBAIKAN: Gunakan key yang sama
    final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    // Debugging: Print semua keys untuk memastikan
    if (isLoggedIn) {
      print('✅ User sudah login (isLoggedIn: true)');
    } else {
      print('❌ User belum login (isLoggedIn: false/null)');
    }

    if (!mounted) return;

    setState(() {
      _isChecking = false;
    });

    // 🔥 LOGIKA YANG BENAR:
    // 1. Cek login status dulu
    // 2. Jika belum login, tampilkan LoginPage
    // 3. SignUpPage hanya diakses dari LoginPage (via "Daftar Sekarang")

    if (isLoggedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainPage()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    }

    // ❌ HAPUS LOGIKA INI:
    // final isRegistered = prefs.getBool('isRegistered') ?? false;
    // if (!isRegistered) {
    //   // JANGAN langsung ke SignUpPage!
    //   // Biarkan user memilih sendiri mau login atau daftar
    // }
  }

  @override
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark, // 🔥 ikon HITAM
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // kode kamu tetap
              ],
            ),
          ),
        ),
      ),
    );
  }
}
