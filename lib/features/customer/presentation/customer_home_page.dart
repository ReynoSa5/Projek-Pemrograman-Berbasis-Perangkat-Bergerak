import 'package:flutter/material.dart';
import 'menu_page.dart';

class CustomerHomePage extends StatefulWidget {
  const CustomerHomePage({super.key});

  @override
  State<CustomerHomePage> createState() => _CustomerHomePageState();
}

class _CustomerHomePageState extends State<CustomerHomePage> {
  int _selectedNavIndex = 0;

  static const Color _bgCream = Color(0xFFFBF8F5);
  static const Color _cardWhite = Color(0xFFFFFFFF);
  static const Color _accentCaramel = Color(0xFFD2863A);
  static const Color _softPeach = Color(0xFFFDF3E7);
  static const Color _borderSoft = Color(0xFFEAE3DA);
  static const Color _textDark = Color(0xFF231914);
  static const Color _textMuted = Color(0xFF6F635B);

  void _showInfoSnackbar(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: _textDark,
      ),
    );
  }

  void _openMenuPage({String initialCategory = 'Semua'}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MenuPage(
          tableLabel: 'MEJA 04',
          initialCategory: initialCategory,
        ),
      ),
    );
  }

  void _openOrderStatusSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: _cardWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Status Pesanan • MEJA 04',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: _textDark,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: _softPeach,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Menunggu Pembayaran',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: _accentCaramel,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Order #0412 • 2x Kopi Susu Gula Aren, 1x Croissant Butter, 1x Kentang Goreng',
                style: TextStyle(fontSize: 13, color: _textDark, height: 1.4),
              ),
              const SizedBox(height: 6),
              const Text(
                'Silakan selesaikan pembayaran di kasir atau via QRIS agar pesanan segera diproses barista.',
                style: TextStyle(fontSize: 12, color: _textMuted, height: 1.35),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _openMenuPage();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _accentCaramel,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Tambah Item di Daftar Menu',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _callWaiterDialog() {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: _cardWhite,
          title: const Text(
            'Panggil Waiter / Bantuan',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: _textDark,
            ),
          ),
          content: const Text(
            'Kirim notifikasi bantuan ke staf cabang Sudirman untuk MEJA 04?',
            style: TextStyle(fontSize: 13, color: _textMuted),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal', style: TextStyle(color: _textMuted)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _showInfoSnackbar('Waiter dipanggil ke MEJA 04. Mohon tunggu sebentar.');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _accentCaramel,
                foregroundColor: Colors.white,
                elevation: 0,
              ),
              child: const Text('Kirim Panggilan'),
            ),
          ],
        );
      },
    );
  }

  void _openHelpSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: _cardWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Pusat Bantuan KopiKita',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: _textDark,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '• Pesan langsung dari meja tanpa antre\n'
                '• Pembayaran bisa tunai di kasir atau QRIS\n'
                '• Butuh bantuan langsung? Panggil waiter ke MEJA 04',
                style: TextStyle(fontSize: 12.5, color: _textMuted, height: 1.5),
              ),
              const SizedBox(height: 14),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  _callWaiterDialog();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _accentCaramel,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.notifications_active_rounded, size: 18),
                label: const Text(
                  'Panggil Waiter Sekarang',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgCream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(),
              const SizedBox(height: 12),
              _buildBranchStatusCard(),
              const SizedBox(height: 12),
              _buildWelcomeBanner(),
              const SizedBox(height: 12),
              _buildTableSessionCard(),
              const SizedBox(height: 14),
              _buildPrimaryOrderButton(),
              const SizedBox(height: 14),
              _buildQuickActionsGrid(),
              const SizedBox(height: 14),
              _buildSecurityFooterNote(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: _softPeach,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _borderSoft),
          ),
          child: const Icon(
            Icons.coffee_rounded,
            color: _textDark,
            size: 26,
          ),
        ),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'KopiKita',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: _textDark,
                height: 1.1,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Cafe Self-Order & Kasir',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: _textMuted,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBranchStatusCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: _cardWhite,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _borderSoft),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.location_on_rounded, color: _accentCaramel, size: 18),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Cabang Sudirman, Jakarta • Meja 04',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: _textDark,
                  ),
                ),
              ),
              Icon(Icons.check_circle_rounded, color: Color(0xFF2E7D32), size: 18),
            ],
          ),
          SizedBox(height: 6),
          Row(
            children: [
              SizedBox(width: 2),
              Icon(Icons.lock_rounded, color: _textMuted, size: 14),
              SizedBox(width: 6),
              Text(
                'Sesi Terverifikasi (Token Meja Aktif)',
                style: TextStyle(
                  fontSize: 12.5,
                  color: _textMuted,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 148,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF3E2723), Color(0xFF6D4C41), Color(0xFFA1887F)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 22),
                child: Icon(
                  Icons.local_cafe_outlined,
                  size: 86,
                  color: Colors.white.withValues(alpha: 0.22),
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withValues(alpha: 0.72),
                    Colors.black.withValues(alpha: 0.35),
                    Colors.transparent,
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Selamat Datang di\nKopiKita!',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      height: 1.15,
                    ),
                  ),
                  SizedBox(height: 8),
                  SizedBox(
                    width: 240,
                    child: Text(
                      'Pesan dari meja, bayar di kasir atau langsung via QRIS tanpa antre.',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFFF5EFEA),
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTableSessionCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _softPeach,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _accentCaramel.withValues(alpha: 0.45)),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 66,
                height: 66,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _cardWhite,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _borderSoft),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.qr_code_2_rounded, size: 32, color: _textDark),
                    Text(
                      'Meja 04',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: _textDark,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Meja Anda: MEJA 04',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: _textDark,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Token tervalidasi via HTTPS • Aman dari pesanan fiktif',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: _textMuted,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: _cardWhite,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: _borderSoft),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_rounded, size: 17, color: _accentCaramel),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Siap pesan? Menu lengkap dan promo hari ini sudah tersedia.',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: _textDark,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryOrderButton() {
    return SizedBox(
      height: 50,
      child: ElevatedButton.icon(
        onPressed: () => _openMenuPage(initialCategory: 'Semua'),
        style: ElevatedButton.styleFrom(
          backgroundColor: _accentCaramel,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: const Icon(Icons.coffee_rounded, size: 20),
        label: const Text(
          'Mulai Pesan Menu',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  Widget _buildQuickActionsGrid() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _QuickActionTile(
                icon: Icons.local_cafe_rounded,
                iconColor: _accentCaramel,
                title: 'Menu Favorit',
                subtitle: 'Lihat Rekomendasi',
                onTap: () => _openMenuPage(initialCategory: 'Kopi'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _QuickActionTile(
                icon: Icons.local_offer_rounded,
                iconColor: _accentCaramel,
                title: 'Promo Hari Ini',
                subtitle: 'Diskon s/d 20%',
                onTap: () => _openMenuPage(initialCategory: 'Semua'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _QuickActionTile(
                icon: Icons.access_time_filled_rounded,
                iconColor: _accentCaramel,
                title: 'Status Pesanan',
                subtitle: 'Pantau Pesanan Anda',
                onTap: _openOrderStatusSheet,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _QuickActionTile(
                icon: Icons.notifications_rounded,
                iconColor: _accentCaramel,
                title: 'Panggil Waiter / Bantuan',
                subtitle: 'Butuh bantuan di Meja 04?',
                onTap: _callWaiterDialog,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSecurityFooterNote() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: _softPeach,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.verified_user_rounded, size: 15, color: _accentCaramel),
          SizedBox(width: 6),
          Flexible(
            child: Text(
              'Sistem Keamanan KopiKita: Enkripsi End-to-End | Total Harga Dihitung di Server',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: _textMuted,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedNavIndex,
      onTap: (index) {
        setState(() => _selectedNavIndex = index);
        if (index == 0) return;
        if (index == 1) {
          _openMenuPage(initialCategory: 'Semua');
          return;
        }
        if (index == 2) {
          _openOrderStatusSheet();
          return;
        }
        if (index == 3) {
          _openHelpSheet();
        }
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: _cardWhite,
      selectedItemColor: _accentCaramel,
      unselectedItemColor: _textMuted,
      selectedFontSize: 12,
      unselectedFontSize: 12,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: 'Beranda',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.menu_book_rounded),
          label: 'Daftar Menu',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.receipt_long_rounded),
          label: 'Pesanan Saya',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.help_rounded),
          label: 'Bantuan',
        ),
      ],
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFFFFFFF),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFEAE3DA)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 18, color: iconColor),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF231914),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6F635B),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}