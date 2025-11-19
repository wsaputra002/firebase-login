import 'package:flutter/material.dart';

/// Layar Aktivitas - Menampilkan riwayat transaksi pengguna
class ActivityScreen extends StatelessWidget {
  const ActivityScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Data aktivitas transaksi
    final activities = [
      {'type': 'BRIVA', 'icon': Icons.store, 'description': 'TOKOPEDIA - 80777000143204851', 'amount': '36.960', 'time': '20 Okt 2025 17:41', 'status': 'Sukses'},
      {'type': 'E Wallet', 'icon': Icons.account_balance_wallet, 'description': 'ShopeePay - 085268899051', 'amount': '50.000', 'time': '20 Okt 2025 13:42', 'status': 'Sukses'},
      {'type': 'E Wallet', 'icon': Icons.account_balance_wallet, 'description': 'ShopeePay - 085268899051', 'amount': '2.000.000', 'time': '20 Okt 2025 13:35', 'status': 'Sukses'},
      {'type': 'Transfer', 'icon': Icons.swap_horiz, 'description': 'BANK BRI - 164501000465538', 'amount': '310.000', 'time': '20 Okt 2025 12:23', 'status': 'Sukses'},
      {'type': 'Pembelian QRIS', 'icon': Icons.qr_code, 'description': 'HALLO COCO - ID10230000007845', 'amount': '10.100', 'time': '18 Okt 2025 20:39', 'status': 'Sukses'},
      {'type': 'E Wallet', 'icon': Icons.account_balance_wallet, 'description': 'DANA - 085809970613', 'amount': '20.000', 'time': '18 Okt 2025 19:37', 'status': 'Sukses'},
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      // AppBar dengan judul dan tombol filter
      appBar: AppBar(
        title: const Text('Aktivitas', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1565C0),
        elevation: 0,
        actions: [IconButton(icon: const Icon(Icons.filter_list, color: Colors.white), onPressed: () {})],
      ),
      // List aktivitas
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: activities.length,
        itemBuilder: (context, index) {
          final activity = activities[index];
          return _buildActivityCard(
            activity['type'] as String,
            activity['icon'] as IconData,
            activity['description'] as String,
            activity['amount'] as String,
            activity['time'] as String,
            activity['status'] as String,
          );
        },
      ),
    );
  }

  /// Card untuk setiap aktivitas transaksi
  Widget _buildActivityCard(String type, IconData icon, String description, String amount, String time, String status) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 2))],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon transaksi
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(color: const Color(0xFFE3F2FD), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: const Color(0xFF1565C0), size: 24),
          ),
          const SizedBox(width: 12),
          // Detail transaksi
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(type, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text(description, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                const SizedBox(height: 8),
                Text('- Rp$amount', style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text(time, style: TextStyle(color: Colors.grey[400], fontSize: 11)),
              ],
            ),
          ),
          // Badge status
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(20)),
            child: Text(status, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}