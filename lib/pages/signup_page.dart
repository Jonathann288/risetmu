import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final namaC = TextEditingController();
  final emailC = TextEditingController();
  final phoneC = TextEditingController();
  final nikC = TextEditingController();
  final alamatC = TextEditingController();
  final passwordC = TextEditingController();
  final confirmC = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  // State untuk error message
  String? _namaError;
  String? _emailError;
  String? _phoneError;
  String? _nikError;
  String? _alamatError;
  String? _passwordError;
  String? _confirmPasswordError;

  // ================= VALIDASI REAL-TIME =================

  void _validateNamaRealTime(String value) {
    final error = _validateNama(value);
    if (_namaError != error) {
      setState(() {
        _namaError = error;
      });
    }
  }

  void _validateEmailRealTime(String value) {
    final error = _validateEmail(value);
    if (_emailError != error) {
      setState(() {
        _emailError = error;
      });
    }
  }

  void _validatePhoneRealTime(String value) {
    final error = _validatePhone(value);
    if (_phoneError != error) {
      setState(() {
        _phoneError = error;
      });
    }
  }

  void _validateNIKRealTime(String value) {
    final error = _validateNIK(value);
    if (_nikError != error) {
      setState(() {
        _nikError = error;
      });
    }
  }

  void _validateAlamatRealTime(String value) {
    final error = _validateAlamat(value);
    if (_alamatError != error) {
      setState(() {
        _alamatError = error;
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

  void _validateConfirmPasswordRealTime(String value) {
    final error = _validateConfirmPassword(value);
    if (_confirmPasswordError != error) {
      setState(() {
        _confirmPasswordError = error;
      });
    }
  }

  // ================= VALIDASI LOGIC =================

  String? _validateNama(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nama wajib diisi';
    }
    if (value.length < 2) {
      return 'Nama minimal 2 karakter';
    }
    if (value.length > 50) {
      return 'Nama maksimal 50 karakter';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return null; // ✅ OPSIONAL
    }

    final emailRegex =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

    if (!emailRegex.hasMatch(value)) {
      return 'Format email tidak valid';
    }

    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'No. HP wajib diisi';
    }

    final phoneRegex = RegExp(r'^[0-9]+$');
    if (!phoneRegex.hasMatch(value)) {
      return 'Hanya boleh mengandung angka';
    }

    if (value.length < 10 || value.length > 13) {
      return 'No. HP harus 10-13 digit';
    }

    if (!value.startsWith('0') && !value.startsWith('8')) {
      return 'Format nomor tidak valid';
    }

    return null;
  }

  String? _validateNIK(String? value) {
    if (value == null || value.isEmpty) {
      return null; // ✅ OPSIONAL
    }

    final nikRegex = RegExp(r'^[0-9]+$');
    if (!nikRegex.hasMatch(value)) {
      return 'NIK hanya boleh angka';
    }

    if (value.length != 16) {
      return 'NIK harus 16 digit';
    }

    return null;
  }

  String? _validateAlamat(String? value) {
    if (value == null || value.isEmpty) {
      return null; // ✅ OPSIONAL
    }

    if (value.length < 10) {
      return 'Alamat terlalu pendek';
    }

    if (value.length > 200) {
      return 'Alamat maksimal 200 karakter';
    }

    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password wajib diisi';
    }

    if (value.length < 8) {
      return 'Password minimal 8 karakter';
    }

    if (value.length > 20) {
      return 'Password maksimal 20 karakter';
    }

    bool hasUpperCase = RegExp(r'[A-Z]').hasMatch(value);
    bool hasLowerCase = RegExp(r'[a-z]').hasMatch(value);
    bool hasDigits = RegExp(r'[0-9]').hasMatch(value);
    bool hasSpecialChar = RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value);

    if (!hasUpperCase || !hasLowerCase || !hasDigits || !hasSpecialChar) {
      return 'Password harus mengandung huruf besar, kecil, angka, dan karakter khusus';
    }

    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Konfirmasi password wajib diisi';
    }

    if (value != passwordC.text) {
      return 'Password tidak sama';
    }

    return null;
  }

  // ================= REGISTER =================

  Future<bool> _isEmailRegistered(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString('email');
    return savedEmail == email;
  }

  Future<void> register() async {
    // Validasi semua field sebelum submit
    setState(() {
      _namaError = _validateNama(namaC.text);
      _emailError = _validateEmail(emailC.text);
      _phoneError = _validatePhone(phoneC.text);
      _nikError = _validateNIK(nikC.text);
      _alamatError = _validateAlamat(alamatC.text);
      _passwordError = _validatePassword(passwordC.text);
      _confirmPasswordError = _validateConfirmPassword(confirmC.text);
    });

    // Jika ada error, jangan lanjutkan
    if (_namaError != null ||
        _emailError != null ||
        _phoneError != null ||
        _nikError != null ||
        _alamatError != null ||
        _passwordError != null ||
        _confirmPasswordError != null) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      await Future.delayed(const Duration(milliseconds: 500));

      final isRegistered = await _isEmailRegistered(emailC.text);
      if (isRegistered) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Email sudah terdaftar'),
            backgroundColor: Colors.orange.shade700,
          ),
        );
        return;
      }

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isRegistered', true);
      await prefs.setBool('isLoggedIn', false);
      await prefs.setString('nama', namaC.text.trim());
      await prefs.setString('email', emailC.text.trim());
      await prefs.setString('phone', phoneC.text.trim());
      await prefs.setString('nik', nikC.text.trim());
      await prefs.setString('alamat', alamatC.text.trim());
      await prefs.setString('password', passwordC.text);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Registrasi berhasil! Silakan login'),
          backgroundColor: Colors.green.shade700,
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  // ================= INPUT DECORATION TANPA ERROR =================

  InputDecoration field(String hint, IconData icon, {Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 13),
      prefixIcon: Icon(icon, color: Colors.teal, size: 20),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.grey.shade100,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: Colors.teal, width: 2),
      ),
      // Hapus semua properti error dari decoration
    );
  }

  @override
  void dispose() {
    namaC.dispose();
    emailC.dispose();
    phoneC.dispose();
    nikC.dispose();
    alamatC.dispose();
    passwordC.dispose();
    confirmC.dispose();
    super.dispose();
  }

  // ================= UI =================

  @override
  @override
  Widget build(BuildContext context) {
    final double horizontalPadding =
        16.0; // 🔥 Padding konsisten untuk semua field

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                "Sign Up",
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
            ),

            const SizedBox(height: 50),

            // ========== NAMA FIELD ==========
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: horizontalPadding), // 🔥
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.18),
                          blurRadius: 10,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      // 🔥 Tambahkan ClipRRect
                      borderRadius: BorderRadius.circular(30),
                      child: TextFormField(
                        controller: namaC,
                        decoration: field("Nama", Icons.person),
                        style: const TextStyle(fontSize: 13),
                        onChanged: _validateNamaRealTime,
                      ),
                    ),
                  ),
                  if (_namaError != null) ...[
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsets.only(left: 8), // 🔥 Sesuaikan
                      child: Text(
                        _namaError!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 15),

            // ========== EMAIL FIELD ==========
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: horizontalPadding), // 🔥
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.18),
                          blurRadius: 10,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      // 🔥 Tambahkan ClipRRect
                      borderRadius: BorderRadius.circular(30),
                      child: TextFormField(
                        controller: emailC,
                        decoration: field("Email", Icons.email),
                        style: const TextStyle(fontSize: 13),
                        onChanged: _validateEmailRealTime,
                      ),
                    ),
                  ),
                  if (_emailError != null) ...[
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsets.only(left: 8), // 🔥 Sesuaikan
                      child: Text(
                        _emailError!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 15),

            // ========== PHONE FIELD ==========
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: horizontalPadding), // 🔥
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.18),
                          blurRadius: 10,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      // 🔥 Tambahkan ClipRRect
                      borderRadius: BorderRadius.circular(30),
                      child: TextFormField(
                        controller: phoneC,
                        decoration: field("No.HP", Icons.phone),
                        style: const TextStyle(fontSize: 13),
                        onChanged: _validatePhoneRealTime,
                      ),
                    ),
                  ),
                  if (_phoneError != null) ...[
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsets.only(left: 8), // 🔥 Sesuaikan
                      child: Text(
                        _phoneError!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 15),

            // ========== NIK FIELD ==========
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: horizontalPadding), // 🔥
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.18),
                          blurRadius: 10,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      // 🔥 Tambahkan ClipRRect
                      borderRadius: BorderRadius.circular(30),
                      child: TextFormField(
                        controller: nikC,
                        decoration: field("NIK", Icons.badge),
                        style: const TextStyle(fontSize: 13),
                        onChanged: _validateNIKRealTime,
                      ),
                    ),
                  ),
                  if (_nikError != null) ...[
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsets.only(left: 8), // 🔥 Sesuaikan
                      child: Text(
                        _nikError!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 15),

            // ========== ALAMAT FIELD ==========
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: horizontalPadding), // 🔥
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.18),
                          blurRadius: 10,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      // 🔥 Tambahkan ClipRRect
                      borderRadius: BorderRadius.circular(30),
                      child: TextFormField(
                        controller: alamatC,
                        decoration: field("Alamat", Icons.location_on),
                        style: const TextStyle(fontSize: 13),
                        onChanged: _validateAlamatRealTime,
                      ),
                    ),
                  ),
                  if (_alamatError != null) ...[
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsets.only(left: 8), // 🔥 Sesuaikan
                      child: Text(
                        _alamatError!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 15),

            // ========== PASSWORD FIELD ==========
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: horizontalPadding), // 🔥
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.18),
                          blurRadius: 10,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      // 🔥 Tambahkan ClipRRect
                      borderRadius: BorderRadius.circular(30),
                      child: TextFormField(
                        controller: passwordC,
                        obscureText: _obscurePassword,
                        style: const TextStyle(fontSize: 13),
                        decoration: field(
                          "Password",
                          Icons.lock,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              size: 20,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                        onChanged: _validatePasswordRealTime,
                      ),
                    ),
                  ),
                  if (_passwordError != null) ...[
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsets.only(left: 8), // 🔥 Sesuaikan
                      child: Text(
                        _passwordError!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 15),

            // Password hint dengan padding yang sama
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding + 10), // 🔥 +10 untuk offset
              child: const Text(
                '• Minimal 8 karakter\n• Mengandung huruf besar dan kecil\n• Mengandung angka\n• Mengandung karakter khusus',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 15),

            // ========== CONFIRM PASSWORD FIELD ==========
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: horizontalPadding), // 🔥
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.18),
                          blurRadius: 10,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      // 🔥 Tambahkan ClipRRect
                      borderRadius: BorderRadius.circular(30),
                      child: TextFormField(
                        controller: confirmC,
                        obscureText: _obscureConfirmPassword,
                        style: const TextStyle(fontSize: 13),
                        decoration: field(
                          "Konfirmasi password",
                          Icons.lock_outline,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureConfirmPassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              size: 20,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureConfirmPassword =
                                    !_obscureConfirmPassword;
                              });
                            },
                          ),
                        ),
                        onChanged: _validateConfirmPasswordRealTime,
                      ),
                    ),
                  ),
                  if (_confirmPasswordError != null) ...[
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsets.only(left: 8), // 🔥 Sesuaikan
                      child: Text(
                        _confirmPasswordError!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ========== REGISTER BUTTON ==========
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: horizontalPadding), // 🔥
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : register,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 0,
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          )
                        : const Text(
                            "Daftar",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
