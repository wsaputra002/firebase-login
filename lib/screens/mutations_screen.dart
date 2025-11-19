import 'package:flutter/material.dart';

/// Layar Mutasi - Menampilkan riwayat mutasi transaksi rekening
class MutationsScreen extends StatefulWidget {
  const MutationsScreen({Key? key}) : super(key: key);

  @override
  State<MutationsScreen> createState() => _MutationsScreenState();
}

class _MutationsScreenState extends State<MutationsScreen> {
  String selectedAccount = '7479 0102 6148 539';

  @override
  Widget build(BuildContext context) {
    // Data mutasi transaksi
    final mutations = [
      {'description': 'Pembayaran Tokopedia 0001xxxx851 via BRImo', 'amount': '36.960,00', 'time': '17:41:01 WIB', 'type': 'debit'},
      {'description': '456042#306137937864#936000021 3442199996', 'amount': '75.000,00', 'time': '14:40:40 WIB', 'type': 'debit'},
      {'description': 'Top Up Shopee 0852xxxx051 ANAXXX DHUX HERX via BRImo', 'amount': '50.000,00', 'time': '13:42:10 WIB', 'type': 'debit'},
      {'description': 'Top Up Shopee 0852xxxx051 ANAXXX DHUX HERX via BRImo', 'amount': '2.000.000,00', 'time': '13:35:06 WIB', 'type': 'debit'},
      {'description': 'BFST7479010261485391Fadilah Dind:BBLUIDJA', 'amount': '70.000,00', 'time': '13:24:19 WIB', 'type': 'credit'},
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      // AppBar dengan judul
      appBar: AppBar(
        title: const Text('Mutasi', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1565C0),
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildAccountSelector(),
          _buildTabBar(),
          // List mutasi
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildDateHeader('20 Okt 2025'),
                ...mutations.map((m) => _buildMutationCard(m['description'] as String, m['amount'] as String, m['time'] as String, m['type'] as String)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Dropdown selector untuk memilih sumber rekening
  Widget _buildAccountSelector() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 2))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Sumber Rekening', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
              const SizedBox(height: 4),
              Text(selectedAccount, style: const TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
        ],
      ),
    );
  }

  /// Tab bar untuk switch antara Mutasi Transaksi dan e-Statement
  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25)),
      child: Row(
        children: [
          // Tab aktif: Mutasi Transaksi
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 5, offset: const Offset(0, 2))]),
              child: const Text('Mutasi Transaksi', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1565C0))),
            ),
          ),
          // Tab tidak aktif: e-Statement
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text('e-Statement', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey[600])),
            ),
          ),
        ],
      ),
    );
  }

  /// Header tanggal untuk grouping mutasi
  Widget _buildDateHeader(String date) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(date, style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold, fontSize: 14)),
    );
  }

  /// Card untuk setiap mutasi transaksi
  Widget _buildMutationCard(String description, String amount, String time, String type) {
    final isCredit = type == 'credit';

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
          // Deskripsi dan waktu transaksi
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(description, style: const TextStyle(fontSize: 13, height: 1.4)),
                const SizedBox(height: 8),
                Text(time, style: TextStyle(color: Colors.grey[400], fontSize: 11)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Nominal dengan warna sesuai tipe (hijau untuk credit, merah untuk debit)
          Text(
            '${isCredit ? '+' : '-'} Rp$amount',
            style: TextStyle(color: isCredit ? Colors.green : Colors.red, fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ],
      ),
    );
  }
}