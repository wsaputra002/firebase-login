import 'package:flutter/material.dart';
import 'login_screen.dart';

/// Layar splash yang ditampilkan saat aplikasi pertama kali dibuka
/// Menampilkan logo BRImo dan informasi regulasi bank
class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  /// Method lifecycle yang dipanggil pertama kali saat widget dibuat
  @override
  void initState() {
    super.initState();
    // Memanggil fungsi untuk navigasi ke halaman login setelah delay
    _navigateToLogin();
  }

  /// Fungsi untuk navigasi ke halaman login setelah delay 3 detik
  /// Menggunakan Future.delayed untuk membuat efek splash screen
  _navigateToLogin() async {
    // Menunggu selama 3 detik
    await Future.delayed(const Duration(seconds: 3), () {});
    
    // Navigasi ke LoginScreen dan menghapus splash screen dari stack
    // pushReplacement digunakan agar user tidak bisa kembali ke splash screen
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  /// Method untuk membangun tampilan UI splash screen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Background gradient biru seperti tema BRI
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter, // Gradient mulai dari atas
            end: Alignment.bottomCenter, // Gradient berakhir di bawah
            colors: [
              Color(0xFF1E88E5), // Warna biru terang
              Color(0xFF1565C0), // Warna biru gelap
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Container untuk logo BRImo dengan shadow
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: const Color(0xFF1565C0), // Background biru
                  borderRadius: BorderRadius.circular(30), // Sudut melengkung
                  boxShadow: [
                    // Efek bayangan untuk kedalaman visual
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3), // Warna bayangan hitam transparan
                      blurRadius: 20, // Tingkat blur bayangan
                      offset: const Offset(0, 10), // Posisi bayangan (x, y)
                    ),
                  ],
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      // Text "BRI" dengan warna putih
                      Text(
                        'BRI',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      // Text "mo" dengan warna oranye (brand color BRImo)
                      Text(
                        'mo',
                        style: TextStyle(
                          color: Color(0xFFFF6F00), // Warna oranye khas BRImo
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              // Spacing besar antara logo dan teks bawah
              const SizedBox(height: 250),
              
              // Informasi regulasi dan pengawasan bank
              const Text(
                'PT Bank Rakyat Indonesia Tbk berizin dan diawasi oleh Otoritas Jasa Keuangan (OJK)\ndan merupakan peserta program penjamin Lembaga Penjamin Simpanan (LPS)',
                textAlign: TextAlign.center, // Text rata tengah
                style: TextStyle(
                  color: Colors.white, // Warna putih
                  fontSize: 10, // Ukuran kecil untuk disclaimer
                ),
              ),
              
              // Spacing kecil sebelum versi
              const SizedBox(height: 20),
              
              // Informasi versi aplikasi
              const Text(
                'Versi 2.87.1',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}