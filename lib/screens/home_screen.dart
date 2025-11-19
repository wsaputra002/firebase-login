import 'package:flutter/material.dart';

/// Layar Home - Menampilkan dashboard utama dengan saldo, quick actions, dan fitur
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showBalance = false;
  final String _balance = '15.247.380';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Gradient background ungu
        decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF6A1B9A), Color(0xFF8E24AA)])),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [_buildBalanceCard(), _buildQuickActions(), _buildPromoBanner(), _buildSearchBar(), _buildFeatureGrid(), const SizedBox(height: 80)],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Header dengan logo BRImo, greeting, dan icon notifikasi/bantuan
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo BRImo
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
            child: RichText(text: const TextSpan(children: [TextSpan(text: 'BRI', style: TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold, fontSize: 16)), TextSpan(text: 'mo', style: TextStyle(color: Color(0xFFFF6F00), fontWeight: FontWeight.bold, fontSize: 16))])),
          ),
          // Greeting
          const Expanded(child: Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Selamat Malam,', style: TextStyle(color: Colors.white, fontSize: 12)), Text('Ananta', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold))]))),
          // Icons
          Row(children: const [Icon(Icons.notifications_outlined, color: Colors.white, size: 24), SizedBox(width: 16), Icon(Icons.help_outline, color: Colors.white, size: 24)]),
        ],
      ),
    );
  }

  /// Card menampilkan saldo dengan toggle visibility
  Widget _buildBalanceCard() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFF1565C0), borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5))]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Saldo Rekening Utama', style: TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 12),
          Row(
            children: [
              // Saldo atau dots
              _showBalance ? Text('Rp $_balance', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)) : Row(children: List.generate(6, (index) => Container(width: 8, height: 8, margin: const EdgeInsets.only(right: 4), decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)))),
              const SizedBox(width: 12),
              // Toggle visibility button
              InkWell(onTap: () => setState(() => _showBalance = !_showBalance), child: Container(padding: const EdgeInsets.all(6), decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle), child: Icon(_showBalance ? Icons.visibility : Icons.visibility_off, color: Colors.white, size: 16))),
            ],
          ),
          const SizedBox(height: 20),
          InkWell(onTap: () {}, child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text('Semua Rekeningmu', style: TextStyle(color: Colors.white, fontSize: 14)), Icon(Icons.chevron_right, color: Colors.white)])),
        ],
      ),
    );
  }

  /// Quick actions (Transfer, BRIVA, PDAM, Pulsa/Data)
  Widget _buildQuickActions() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [_buildQuickActionItem(Icons.swap_horiz, 'Transfer'), _buildQuickActionItem(Icons.credit_card, 'BRIVA'), _buildQuickActionItem(Icons.water_drop, 'PDAM'), _buildQuickActionItem(Icons.phone_android, 'Pulsa/Data')]),
    );
  }

  Widget _buildQuickActionItem(IconData icon, String label) {
    return Column(children: [Container(width: 56, height: 56, decoration: BoxDecoration(color: const Color(0xFFE3F2FD), borderRadius: BorderRadius.circular(16)), child: Icon(icon, color: const Color(0xFF1565C0), size: 28)), const SizedBox(height: 8), Text(label, style: const TextStyle(fontSize: 11), textAlign: TextAlign.center)]);
  }

  /// Banner promo emas
  Widget _buildPromoBanner() {
    return Container(margin: const EdgeInsets.all(16), padding: const EdgeInsets.all(16), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFFF6F00), Color(0xFFFFB300)]), borderRadius: BorderRadius.circular(20)), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [Text('5 Cara Jadi Sultan Tanpa Warisan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)), SizedBox(height: 4), Text('Beli, jual, transfer, cetak & cicil emas', style: TextStyle(color: Colors.white, fontSize: 11))])), Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)), child: const Text('Mulai →', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFF6F00))))]));
  }

  /// Search bar untuk cari fitur
  Widget _buildSearchBar() {
    return Container(margin: const EdgeInsets.symmetric(horizontal: 16), padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2))]), child: Row(children: const [Icon(Icons.search, color: Color(0xFF1565C0)), SizedBox(width: 12), Text('Cari fitur', style: TextStyle(color: Colors.grey))]));
  }

  /// Grid fitur-fitur aplikasi
  Widget _buildFeatureGrid() {
    final features = [
      {'icon': Icons.add_card, 'label': 'Top Up', 'badge': false},
      {'icon': Icons.credit_card, 'label': 'BRIZZI', 'badge': false},
      {'icon': Icons.receipt, 'label': 'Tagihan', 'badge': false},
      {'icon': Icons.atm, 'label': 'Setor &\nTarik Tunai', 'badge': false},
      {'icon': Icons.shopping_bag, 'label': 'Lifestyle', 'badge': true},
      {'icon': Icons.credit_card_outlined, 'label': 'Debit\nVirtual', 'badge': false},
      {'icon': Icons.account_balance_wallet, 'label': 'Catatan\nKeuangan', 'badge': false},
      {'icon': Icons.trending_up, 'label': 'Investasi', 'badge': true},
    ];

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(children: [GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 4, mainAxisSpacing: 20, crossAxisSpacing: 10, children: features.map((f) => _buildFeatureItem(f['icon'] as IconData, f['label'] as String, f['badge'] as bool)).toList()), const SizedBox(height: 16), Row(mainAxisAlignment: MainAxisAlignment.center, children: const [Text('Lainnya', style: TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold)), Icon(Icons.keyboard_arrow_down, color: Color(0xFF1565C0))])]),
    );
  }

  Widget _buildFeatureItem(IconData icon, String label, bool hasBadge) {
    return Stack(children: [Column(mainAxisAlignment: MainAxisAlignment.center, children: [Container(width: 48, height: 48, decoration: BoxDecoration(color: const Color(0xFFE3F2FD), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: const Color(0xFF1565C0), size: 24)), const SizedBox(height: 6), Text(label, style: const TextStyle(fontSize: 10), textAlign: TextAlign.center, maxLines: 2)]), if (hasBadge) Positioned(top: 0, right: 10, child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle)))]);
  }
}