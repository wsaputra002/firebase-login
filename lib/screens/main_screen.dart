// Import package Flutter Material untuk UI components
import 'package:flutter/material.dart';
// Import screen-screen yang akan ditampilkan di bottom navigation
import 'home_screen.dart';
import 'mutations_screen.dart';
import 'activity_screen.dart';
import 'account_screen.dart';

/// MainScreen adalah layar utama aplikasi yang menampilkan bottom navigation bar
/// dengan 5 menu: Home, Mutasi, QR Scanner (FAB), Aktivitas, dan Akun
class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // Menyimpan index menu yang sedang aktif/dipilih
  int _selectedIndex = 0;

  // List widget untuk setiap screen yang ditampilkan sesuai menu yang dipilih
  final List<Widget> _screens = [
    const HomeScreen(),        // Index 0: Home
    const MutationsScreen(),   // Index 1: Mutasi
    const SizedBox(),          // Index 2: Placeholder untuk QR Scanner (tidak dipakai karena pakai modal)
    const ActivityScreen(),    // Index 3: Aktivitas
    const AccountScreen(),     // Index 4: Akun
  ];

  /// Method untuk menangani ketika item di bottom navigation di-tap
  /// Jika index 2 (QR Scanner), tampilkan modal bottom sheet
  /// Selain itu, update selectedIndex untuk ganti screen
  void _onItemTapped(int index) {
    if (index == 2) {
      // Jika tombol QR Scanner (FAB) ditekan, tampilkan modal
      _showQRScanner();
    } else {
      // Update state untuk mengganti screen yang ditampilkan
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  /// Method untuk menampilkan modal bottom sheet QR Scanner
  /// Modal ini muncul dari bawah dengan animasi dan tampilan UI QR Scanner
  void _showQRScanner() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent, // Background transparan untuk custom decoration
      builder: (context) => Container(
        height: 300, // Tinggi modal
        decoration: const BoxDecoration(
          color: Colors.white,
          // Membuat sudut atas modal melengkung
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        // Konten modal: icon QR dan text
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            // Icon QR Scanner
            Icon(Icons.qr_code_scanner, size: 80, color: Color.fromARGB(255, 248, 248, 249)),
            SizedBox(height: 20),
            // Label QR Scanner
            Text(
              'QR Scanner',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menampilkan screen sesuai index yang dipilih
      body: _screens[_selectedIndex],
      
      // Bottom Navigation Bar dengan notch untuk FAB
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(), // Membuat notch (lekukan) untuk FAB
        notchMargin: 8, // Jarak antara FAB dan bottom bar
        child: SizedBox(
          height: 65, // Tinggi bottom navigation bar
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Menu Home (index 0)
              _buildNavItem(Icons.home, 'Home', 0),
              // Menu Mutasi (index 1)
              _buildNavItem(Icons.receipt_long, 'Mutasi', 1),
              // Space kosong untuk tempat FAB
              const SizedBox(width: 40),
              // Menu Aktivitas (index 3)
              _buildNavItem(Icons.mail_outline, 'Aktivitas', 3),
              // Menu Akun (index 4)
              _buildNavItem(Icons.person_outline, 'Akun', 4),
            ],
          ),
        ),
      ),
      
      // Floating Action Button untuk QR Scanner di tengah bottom bar
      floatingActionButton: FloatingActionButton(
        onPressed: () => _onItemTapped(2), // Trigger index 2 untuk QR Scanner
        backgroundColor: const Color(0xFF1565C0), // Warna biru BRI
        child: const Icon(Icons.qr_code_scanner, size: 32, color: Colors.white),
      ),
      // Posisi FAB di tengah dan docked (menempel) di bottom bar
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  /// Method untuk membuat item navigation bar
  /// @param icon: Icon yang ditampilkan
  /// @param label: Text label di bawah icon
  /// @param index: Index menu untuk menentukan apakah sedang aktif
  Widget _buildNavItem(IconData icon, String label, int index) {
    // Cek apakah item ini sedang dipilih
    final isSelected = _selectedIndex == index;
    
    return InkWell(
      onTap: () => _onItemTapped(index), // Handler ketika item di-tap
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon dengan warna berbeda jika sedang aktif
          Icon(
            icon,
            color: isSelected ? const Color(0xFF1565C0) : Colors.grey, // Biru jika aktif, abu-abu jika tidak
            size: 26,
          ),
          const SizedBox(height: 4), // Spacing antara icon dan label
          // Label dengan warna berbeda jika sedang aktif
          Text(
            label,
            style: TextStyle(
              color: isSelected ? const Color(0xFF1565C0) : Colors.grey, // Biru jika aktif, abu-abu jika tidak
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}