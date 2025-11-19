import 'package:flutter/material.dart';
import 'main_screen.dart';

/// Layar login aplikasi BRImo
/// Menampilkan Fast Menu dan form login
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);
  
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controller untuk input username dan password
  final _user = TextEditingController(), _pass = TextEditingController();
  
  // State variables untuk mengontrol tampilan
  bool _showPass = false,    // Menampilkan/menyembunyikan password
       _showForm = false,    // Toggle antara Fast Menu dan Form Login
       _canLogin = false;    // Status validasi form (enable/disable tombol login)

  /// Lifecycle method yang dipanggil saat widget pertama kali dibuat
  @override
  void initState() {
    super.initState();
    // Menambahkan listener untuk validasi real-time
    _user.addListener(_check);
    _pass.addListener(_check);
  }

  /// Fungsi untuk validasi form login
  /// Enable tombol login jika username dan password tidak kosong
  _check() => setState(() => _canLogin = _user.text.isNotEmpty && _pass.text.isNotEmpty);

  /// Lifecycle method untuk membersihkan resources saat widget dihancurkan
  @override
  void dispose() {
    // Dispose controller untuk mencegah memory leak
    _user.dispose();
    _pass.dispose();
    super.dispose();
  }

  /// Method utama untuk membangun UI
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      // Background gradient biru khas BRI
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1976D2), Color(0xFF1565C0)]
        )
      ),
      child: SafeArea(
        child: Stack(
          children: [
            // Header dengan ID button, logo, dan Kontak Kami button (posisi fixed di atas)
            Positioned(top: 20, left: 0, right: 0, child: _header()),
            
            // Main content area
            Column(
              children: [
                const SizedBox(height: 70), // Spacing untuk header
                const Spacer(), // Push konten ke tengah
                
                // Tagline aplikasi
                const Text(
                  'Cari Aktivitas Seru, Cukup\ndari BRImo!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    height: 1.3
                  )
                ),
                
                const Spacer(), // Push konten ke bawah
                
                // Toggle antara Fast Menu dan Form Login
                _showForm ? _loginForm() : _fastMenu(),
              ],
            ),
          ],
        ),
      ),
    ),
  );

  /// Widget untuk header bagian atas
  /// Berisi: ID Card button, Logo BRImo, Kontak Kami button
  Widget _header() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Tombol ID Card (kiri)
        _btn(Icons.credit_card, 'ID', Colors.white, Colors.red, Colors.black, 20, 8, 14),
        
        // Logo BRImo (tengah)
        Column(children: const [
          Text('BRI', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          Text('mo', style: TextStyle(color: Color(0xFFFF6F00), fontSize: 20, fontWeight: FontWeight.bold)),
        ]),
        
        // Tombol Kontak Kami (kanan) dengan border
        _btn(
          Icons.headset_mic,
          'Kontak\nKami',
          const Color(0xFF1565C0),
          Colors.white,
          Colors.white,
          18, 6, 10,
          border: Border.all(color: Colors.white.withOpacity(0.3))
        ),
      ],
    ),
  );

  /// Widget reusable untuk membuat button di header
  /// Parameters:
  /// - icon: Icon yang ditampilkan
  /// - text: Text label button
  /// - bg: Background color
  /// - iconColor: Warna icon
  /// - textColor: Warna text
  /// - iconSize: Ukuran icon
  /// - spacing: Jarak antara icon dan text
  /// - fontSize: Ukuran font text
  /// - border: Optional border decoration
  Widget _btn(IconData icon, String text, Color bg, Color iconColor, Color textColor, double iconSize, double spacing, double fontSize, {BoxBorder? border}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(20),
      border: border
    ),
    child: Row(children: [
      Icon(icon, color: iconColor, size: iconSize),
      SizedBox(width: spacing),
      Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: fontSize,
          fontWeight: text == 'ID' ? FontWeight.bold : FontWeight.normal,
          height: text == 'ID' ? 1 : 1.2
        )
      )
    ]),
  );

  /// Widget untuk menampilkan Fast Menu
  /// Berisi: Judul, scrollable menu icons, page indicator, tombol login, dan face ID
  Widget _fastMenu() => Container(
    decoration: const BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30)
      )
    ),
    child: Column(
      children: [
        const SizedBox(height: 40),
        
        // Judul "Fast Menu" dengan icon info
        Row(mainAxisAlignment: MainAxisAlignment.center, children: const [
          Text('Fast Menu', style: TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold, fontSize: 18)),
          SizedBox(width: 8),
          Icon(Icons.info_outline, color: Color(0xFF1565C0), size: 22),
        ]),
        
        const SizedBox(height: 30),
        
        Column(
          children: [
            // Horizontal scrollable list untuk menu items
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 30),
                children: [
                  _item(Icons.qr_code_scanner, 'QRIS'),
                  _item(Icons.credit_card, 'BRIZZI'),
                  _item(Icons.account_balance_wallet, 'E Wallet'),
                  _item(Icons.store, 'BRIVA'),
                  _item(Icons.swap_horiz, 'Transfer'),
                ],
              ),
            ),
            
            const SizedBox(height: 15),
            
            // Page indicator dots (menunjukkan halaman aktif)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _ind(true),  // Indikator aktif
                const SizedBox(width: 6),
                _ind(false), // Indikator tidak aktif
              ]
            ),
          ],
        ),
        
        const SizedBox(height: 35),
        
        // Tombol Login dan Face ID
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              // Tombol Login (expanded untuk mengambil sisa ruang)
              Expanded(
                child: ElevatedButton(
                  onPressed: () => setState(() => _showForm = true), // Toggle ke form login
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1565C0),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 0
                  ),
                  child: const Text('Login', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
              
              const SizedBox(width: 15),
              
              // Tombol Face ID (ukuran fixed)
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFF1565C0),
                  borderRadius: BorderRadius.circular(15)
                ),
                child: const Icon(Icons.face_retouching_natural, color: Colors.white, size: 35),
              ),
            ],
          ),
        ),
        
        const SizedBox(height: 35),
      ],
    ),
  );

  /// Widget untuk membuat item menu di Fast Menu
  /// Parameters:
  /// - i: Icon yang ditampilkan
  /// - l: Label text di bawah icon
  Widget _item(IconData i, String l) => Container(
    margin: const EdgeInsets.only(right: 20),
    child: Column(children: [
      // Container icon dengan background biru muda
      Container(
        width: 68,
        height: 68,
        decoration: BoxDecoration(
          color: const Color(0xFFE3F2FD),
          borderRadius: BorderRadius.circular(20)
        ),
        child: Icon(i, color: const Color(0xFF1565C0), size: 34),
      ),
      const SizedBox(height: 10),
      // Label text
      Text(l, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87)),
    ]),
  );

  /// Widget untuk membuat indicator dot (page indicator)
  /// Parameter a: true untuk indikator aktif, false untuk tidak aktif
  Widget _ind(bool a) => Container(
    width: 25,
    height: 4,
    decoration: BoxDecoration(
      color: a ? const Color(0xFF1565C0) : Colors.grey[300], // Biru jika aktif, abu-abu jika tidak
      borderRadius: BorderRadius.circular(2)
    )
  );

  /// Widget untuk menampilkan form login
  /// Berisi: Tab header, input username, input password, tombol login, dan forgot password
  Widget _loginForm() => Container(
    decoration: const BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30)
      )
    ),
    child: Column(
      children: [
        const SizedBox(height: 20),
        
        // Header dengan tab "Batalkan" dan "Login"
        Row(children: [
          // Tab Batalkan (kembali ke Fast Menu)
          Expanded(
            child: TextButton(
              onPressed: () => setState(() => _showForm = false),
              child: const Text('Batalkan', style: TextStyle(color: Color(0xFF1565C0), fontSize: 16, fontWeight: FontWeight.bold))
            )
          ),
          // Tab Login (aktif dengan underline)
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Color(0xFF1565C0), width: 3))
              ),
              child: const Text('Login', textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))
            )
          ),
        ]),
        
        const SizedBox(height: 30),
        
        // Input field Username dengan tombol "Ganti Akun"
        _field(
          _user,
          Icons.person_outline,
          'Username',
          false,
          extra: TextButton(
            onPressed: () {},
            child: const Text('Ganti Akun', style: TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold))
          )
        ),
        
        const SizedBox(height: 16),
        
        // Input field Password dengan toggle visibility
        _field(_pass, Icons.lock_outline, 'Password', true),
        
        const SizedBox(height: 24),
        
        // Tombol Login (enabled/disabled berdasarkan validasi)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              // Navigasi ke MainScreen jika form valid
              onPressed: _canLogin ? () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (c) => const MainScreen())
              ) : null,
              style: ElevatedButton.styleFrom(
                // Warna berubah berdasarkan status validasi
                backgroundColor: _canLogin ? const Color(0xFF1565C0) : Colors.grey[300],
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: _canLogin ? 2 : 0
              ),
              child: Text(
                'Login',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: _canLogin ? Colors.white : Colors.grey
                )
              ),
            ),
          ),
        ),
        
        const SizedBox(height: 20),
        
        // Link untuk lupa username/password
        TextButton(
          onPressed: () {},
          child: const Text('Lupa Username/Password?', style: TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold, fontSize: 14))
        ),
        
        const SizedBox(height: 20),
      ],
    ),
  );

  /// Widget reusable untuk membuat text field
  /// Parameters:
  /// - c: TextEditingController
  /// - i: Icon untuk field
  /// - h: Hint text placeholder
  /// - p: Boolean untuk password field (dengan obscure text)
  /// - extra: Widget tambahan di sebelah kanan (optional, contoh: tombol "Ganti Akun")
  Widget _field(TextEditingController c, IconData i, String h, bool p, {Widget? extra}) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12)
      ),
      child: Row(children: [
        // Icon field
        Icon(i, color: Colors.grey),
        const SizedBox(width: 12),
        
        // Text input field
        Expanded(
          child: TextField(
            controller: c,
            obscureText: p && !_showPass, // Sembunyikan text jika password dan _showPass false
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: h
            )
          )
        ),
        
        // Widget tambahan atau toggle visibility untuk password
        if (extra != null)
          extra
        else if (p)
          IconButton(
            icon: Icon(
              _showPass ? Icons.visibility_outlined : Icons.visibility_off_outlined,
              color: Colors.grey
            ),
            onPressed: () => setState(() => _showPass = !_showPass), // Toggle show/hide password
          ),
      ]),
    ),
  );
}