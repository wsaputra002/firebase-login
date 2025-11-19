import 'package:flutter/material.dart';

/// Layar Akun - Menampilkan profil pengguna, pengaturan, dan keamanan
class AccountScreen extends StatefulWidget {
  const AccountScreen({Key? key}) : super(key: key);

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  bool _biometricEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Gradient background biru
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1E88E5), Color(0xFF1565C0)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header "Akun"
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('Akun', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              // Konten scrollable
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildProfileCard(),
                      _buildSettingsSection(),
                      _buildSecuritySection(),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Card profil pengguna dengan avatar, nama, dan poin
  Widget _buildProfileCard() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Row(
        children: [
          // Avatar dengan inisial
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(color: const Color(0xFFE3F2FD), borderRadius: BorderRadius.circular(25)),
            child: const Center(child: Text('AH', style: TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold, fontSize: 18))),
          ),
          const SizedBox(width: 12),
          // Nama dan poin
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('ANANTA DHUA HERYANTY', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Row(
                  children: const [
                    Icon(Icons.diamond, color: Color(0xFF1565C0), size: 14),
                    SizedBox(width: 4),
                    Text('9.888 Poin', style: TextStyle(color: Color(0xFF1565C0), fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  /// Section pengaturan dengan menu items
  Widget _buildSettingsSection() {
    final items = [
      {'icon': Icons.flash_on, 'title': 'Fast Menu'},
      {'icon': Icons.refresh, 'title': 'Update Rekening'},
      {'icon': Icons.credit_card, 'title': 'Pengelolaan Kartu'},
      {'icon': Icons.qr_code, 'title': 'Sumber Dana QRIS'},
      {'icon': Icons.language, 'title': 'Bahasa'},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(padding: EdgeInsets.all(16.0), child: Text('Pengaturan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
          ...items.map((item) => Column(
            children: [
              if (items.indexOf(item) > 0) const Divider(height: 1, indent: 52),
              _buildMenuItem(item['icon'] as IconData, item['title'] as String),
            ],
          )),
        ],
      ),
    );
  }

  /// Section keamanan dengan menu items dan toggle biometric
  Widget _buildSecuritySection() {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(padding: EdgeInsets.all(16.0), child: Text('Keamanan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
          _buildMenuItem(Icons.lock_outline, 'Ubah Pin'),
          const Divider(height: 1, indent: 52),
          _buildMenuItem(Icons.lock, 'Ubah Password'),
          const Divider(height: 1, indent: 52),
          _buildToggleItem(Icons.fingerprint, 'Login Fingerprint / FaceID', _biometricEnabled, (value) => setState(() => _biometricEnabled = value)),
        ],
      ),
    );
  }

  /// Widget untuk menu item dengan icon dan chevron
  Widget _buildMenuItem(IconData icon, String title) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey[600], size: 24),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: const TextStyle(fontSize: 14))),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  /// Widget untuk item dengan toggle switch
  Widget _buildToggleItem(IconData icon, String title, bool value, Function(bool) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey[600], size: 24),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: const TextStyle(fontSize: 14))),
          Switch(value: value, onChanged: onChanged, activeColor: const Color(0xFF1565C0)),
        ],
      ),
    );
  }
}