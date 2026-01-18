import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:risetmu/navigation_page.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final emailC = TextEditingController();
  final passwordC = TextEditingController();
  bool rememberMe = false;
  bool _isLoading = false;
  bool _obscurePassword = true;

  // State untuk error message
  String? _emailError;
  String? _passwordError;

  // Responsive helper methods
  double get _screenWidth => MediaQuery.of(context).size.width;
  double get _screenHeight => MediaQuery.of(context).size.height;
  bool get _isSmallScreen => _screenWidth < 600;
  bool get _isMediumScreen => _screenWidth >= 600 && _screenWidth < 1200;
  bool get _isLargeScreen => _screenWidth >= 1200;
  bool get _isPortrait =>
      MediaQuery.of(context).orientation == Orientation.portrait;

  // Responsive font sizes
  double get _titleFontSize {
    if (_isSmallScreen) return 37;
    if (_isMediumScreen) return 43;
    return 32;
  }

  double get _bodyFontSize {
    if (_isSmallScreen) return 13;
    if (_isMediumScreen) return 16;
    return 18;
  }

  double get _buttonFontSize {
    if (_isSmallScreen) return 16;
    if (_isMediumScreen) return 20;
    return 20;
  }

  // Responsive padding
  EdgeInsets get _contentPadding {
    if (_isLargeScreen) {
      return EdgeInsets.symmetric(
        horizontal: _screenWidth * 0.2,
        vertical: _isPortrait ? 40 : 20,
      );
    }
    if (_isMediumScreen) {
      return EdgeInsets.symmetric(
        horizontal: _screenWidth * 0.15,
        vertical: _isPortrait ? 30 : 20,
      );
    }
    return EdgeInsets.symmetric(
      horizontal: _isPortrait ? 24 : 32,
      vertical: _isPortrait ? 20 : 16,
    );
  }

  // Responsive spacing
  double get _spacingSmall => _isPortrait ? 10 : 8;
  double get _spacingMedium => _isPortrait ? 20 : 16;
  double get _spacingLarge => _isPortrait ? 30 : 24;

  // Responsive button height
  double get _buttonHeight {
    if (_isSmallScreen) return 48;
    if (_isMediumScreen) return 52;
    return 56;
  }

  // Responsive field height
  double get _fieldHeight {
    if (_isSmallScreen) return 50;
    if (_isMediumScreen) return 55;
    return 60;
  }

  // Validasi email/nomor HP (tanpa langsung menampilkan error di field)
  String? _validateEmailOrPhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email atau nomor HP wajib diisi';
    }

    final emailRegex =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    final phoneRegex = RegExp(r'^[0-9]{10,13}$');

    if (!emailRegex.hasMatch(value) && !phoneRegex.hasMatch(value)) {
      return 'Masukkan email atau nomor HP yang valid';
    }

    return null;
  }

  // Validasi password (tanpa langsung menampilkan error di field)
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password wajib diisi';
    }

    if (value.length < 6) {
      return 'Password minimal 6 karakter';
    }

    return null;
  }

  // Validasi real-time untuk update error state
  void _validateEmailRealTime(String value) {
    final error = _validateEmailOrPhone(value);
    if (_emailError != error) {
      setState(() {
        _emailError = error;
      });
    }
  }

  void _validatePasswordRealTime(String value) {
    final error = _validatePassword(value);
    if (_passwordError != error) {
      setState(() {
        _passwordError = error;
      });
    }
  }

  Future<void> login() async {
    // Reset error state
    setState(() {
      _emailError = _validateEmailOrPhone(emailC.text);
      _passwordError = _validatePassword(passwordC.text);
    });

    // Jika ada error, jangan lanjutkan
    if (_emailError != null || _passwordError != null) {
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      _isLoading = true;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      await Future.delayed(const Duration(milliseconds: 500));

      final savedEmail = prefs.getString('email');
      final savedPhone = prefs.getString('phone');
      final savedPassword = prefs.getString('password');

      final input = emailC.text.trim();
      final isEmail = input.contains('@');

      // ===== VALIDASI EMAIL / NOMOR HP =====
      if (isEmail) {
        if (input != savedEmail) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Email tidak terdaftar'),
              backgroundColor: Colors.red.shade700,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
          return;
        }
      } else {
        if (input != savedPhone) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Nomor HP tidak terdaftar'),
              backgroundColor: Colors.red.shade700,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
          return;
        }
      }

      // ===== VALIDASI PASSWORD =====
      if (passwordC.text != savedPassword) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Password salah'),
            backgroundColor: Colors.red.shade700,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
        return;
      }

      // ===== LOGIN BERHASIL =====
      await prefs.setBool('isLoggedIn', true);

      if (rememberMe) {
        await prefs.setBool('rememberMe', true);
      } else {
        await prefs.remove('rememberMe');
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Login berhasil!'),
          backgroundColor: Colors.green.shade700,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainPage()),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // Load preferensi "Ingat Saya" saat init
  @override
  void initState() {
    super.initState();
    _loadRememberMe();
  }

  Future<void> _loadRememberMe() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      rememberMe = prefs.getBool('rememberMe') ?? false;
      if (rememberMe) {
        emailC.text = prefs.getString('email') ?? '';
        passwordC.text = prefs.getString('password') ?? '';
      }
    });
  }

  // InputDecoration tanpa error handling di dalam field
  InputDecoration field(String hint, IconData icon, {bool isPassword = false}) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: Colors.teal),
      filled: true,
      fillColor: Colors.grey.shade100,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 20,
        vertical: _isSmallScreen ? 18 : 22,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.teal, width: 2),
      ),
      // Hapus semua properti error dari decoration
    );
  }

  @override
  void dispose() {
    emailC.dispose();
    passwordC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.dark,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: _contentPadding,
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Logo/Image untuk screen besar
                            if (_isLargeScreen && _isPortrait)
                              Container(
                                height: _screenHeight * 0.2,
                                margin: EdgeInsets.only(bottom: _spacingLarge),
                                child: Image.asset(
                                  'assets/logo.png',
                                  fit: BoxFit.contain,
                                ),
                              ),

                            // Title Section
                            Text(
                              "Sign In",
                              style: TextStyle(
                                fontSize: _titleFontSize,
                                fontWeight: FontWeight.bold,
                                color: Colors.teal,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: _spacingSmall),
                            Text(
                              "Silakan masuk dengan akun Anda",
                              style: TextStyle(
                                fontSize: _bodyFontSize,
                                color: Colors.grey,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: _spacingLarge),

                            // ========== EMAIL FIELD DENGAN ERROR DI LUAR ==========
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.12),
                                        blurRadius: 10,
                                        offset: const Offset(0, 8),
                                      ),
                                    ],
                                  ),
                                  child: TextFormField(
                                    controller: emailC,
                                    decoration: field("Email / No. HP", Icons.person),
                                    keyboardType: TextInputType.text,
                                    textInputAction: TextInputAction.next,
                                    onChanged: _validateEmailRealTime,
                                    style: TextStyle(fontSize: _bodyFontSize),
                                  ),
                                ),
                                // ERROR MESSAGE DI LUAR SHADOW BOX
                                if (_emailError != null) ...[
                                  const SizedBox(height: 6),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 16),
                                    child: Text(
                                      _emailError!,
                                      style: TextStyle(
                                        fontSize: _isSmallScreen ? 12 : 13,
                                        color: Colors.red,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            SizedBox(height: _spacingMedium),

                            // ========== PASSWORD FIELD DENGAN ERROR DI LUAR ==========
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.12),
                                        blurRadius: 10,
                                        offset: const Offset(0, 8),
                                      ),
                                    ],
                                  ),
                                  child: TextFormField(
                                    controller: passwordC,
                                    obscureText: _obscurePassword,
                                    decoration: field(
                                      "Password",
                                      Icons.lock,
                                    ).copyWith(
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          _obscurePassword
                                              ? Icons.visibility_off
                                              : Icons.visibility,
                                          color: Colors.teal,
                                          size: _isSmallScreen ? 20 : 24,
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            _obscurePassword = !_obscurePassword;
                                          });
                                        },
                                      ),
                                    ),
                                    textInputAction: TextInputAction.done,
                                    onChanged: _validatePasswordRealTime,
                                    onFieldSubmitted: (_) => login(),
                                    style: TextStyle(fontSize: _bodyFontSize),
                                  ),
                                ),
                                // ERROR MESSAGE DI LUAR SHADOW BOX
                                if (_passwordError != null) ...[
                                  const SizedBox(height: 6),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 16),
                                    child: Text(
                                      _passwordError!,
                                      style: TextStyle(
                                        fontSize: _isSmallScreen ? 12 : 13,
                                        color: Colors.red,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            SizedBox(height: _spacingSmall),

                            // Remember Me & Forgot Password
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Transform.scale(
                                      scale: _isSmallScreen ? 0.9 : 1.0,
                                      child: Switch(
                                        value: rememberMe,
                                        onChanged: (v) =>
                                            setState(() => rememberMe = v),
                                        activeColor: Colors.teal,
                                        activeTrackColor:
                                            Colors.teal.withOpacity(0.4),
                                        inactiveThumbColor:
                                            Colors.grey.shade400,
                                        inactiveTrackColor:
                                            Colors.grey.shade300,
                                      ),
                                    ),
                                    Text(
                                      "Ingat Saya",
                                      style: TextStyle(
                                        fontSize: _bodyFontSize,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 4),

                                Center(
                                  child: TextButton(
                                    onPressed: () {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Fitur lupa password belum tersedia',
                                            style: TextStyle(
                                                fontSize: _bodyFontSize),
                                          ),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      "Lupa Kata Sandi?",
                                      style: TextStyle(
                                        fontSize: _bodyFontSize,
                                        color: Colors.teal,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: _spacingLarge),

                            // Login Button
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.08),
                                    blurRadius: 10,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: SizedBox(
                                width: double.infinity,
                                height: _buttonHeight,
                                child: _isLoading
                                    ? ElevatedButton(
                                        onPressed: null,
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.teal.shade300,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                                _isSmallScreen ? 25 : 30),
                                          ),
                                        ),
                                        child: SizedBox(
                                          height: _isSmallScreen ? 18 : 22,
                                          width: _isSmallScreen ? 18 : 22,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor: AlwaysStoppedAnimation(
                                                Colors.white),
                                          ),
                                        ),
                                      )
                                    : ElevatedButton(
                                        onPressed: login,
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.teal,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                                _isSmallScreen ? 25 : 30),
                                          ),
                                          elevation: 3,
                                        ),
                                        child: Text(
                                          "Masuk",
                                          style: TextStyle(
                                            fontSize: _buttonFontSize,
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                              ),
                            ),

                            SizedBox(height: _spacingLarge),

                            // Divider
                            Row(
                              children: [
                                const Expanded(
                                  child: Divider(
                                    color: Colors.grey,
                                    thickness: 0.5,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: _isSmallScreen ? 10 : 15),
                                  child: Text(
                                    "atau",
                                    style: TextStyle(
                                      fontSize: _bodyFontSize,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                                const Expanded(
                                  child: Divider(
                                    color: Colors.grey,
                                    thickness: 0.5,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: _spacingLarge),

                            // Sign Up Section
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Belum punya akun? ',
                                  style: TextStyle(
                                    fontSize: _bodyFontSize,
                                    color: Colors.grey,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const SignUpPage(),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    'Sign Up',
                                    style: TextStyle(
                                      fontSize: _bodyFontSize,
                                      color: Colors.teal,
                                      fontWeight: FontWeight.bold,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // Spacer untuk tablet/desktop dalam landscape
                            if (_isMediumScreen && !_isPortrait)
                              SizedBox(height: _screenHeight * 0.1),
                            if (_isLargeScreen && !_isPortrait)
                              SizedBox(height: _screenHeight * 0.15),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}