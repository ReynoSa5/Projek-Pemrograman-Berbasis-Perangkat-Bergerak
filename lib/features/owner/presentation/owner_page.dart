import 'package:flutter/material.dart';

class OwnerTopMenuItem {
  final String name;
  final String summary;
  final double progress;

  const OwnerTopMenuItem({
    required this.name,
    required this.summary,
    required this.progress,
  });
}

class OwnerAuditEntry {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String detail;

  const OwnerAuditEntry({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.detail,
  });
}

class OwnerPage extends StatefulWidget {
  const OwnerPage({super.key});

  @override
  State<OwnerPage> createState() => _OwnerPageState();
}

class _OwnerPageState extends State<OwnerPage> {
  static const Color _bgLight = Color(0xFFF5F7FA);
  static const Color _cardWhite = Color(0xFFFFFFFF);
  static const Color _navyHeader = Color(0xFF13293D);
  static const Color _navyAccent = Color(0xFF1E4E79);
  static const Color _borderLight = Color(0xFFE1E6EC);
  static const Color _textDark = Color(0xFF1A242E);
  static const Color _textMuted = Color(0xFF64748B);
  static const Color _greenPositive = Color(0xFF1B7A43);
  static const Color _amberWarn = Color(0xFFD97706);
  static const Color _warnBannerBg = Color(0xFFFFF8EB);
  static const Color _warnBannerBorder = Color(0xFFFDE68A);

  int _selectedNavIndex = 0;
  String _selectedPeriod = 'Hari Ini (14 Des)';
  final List<String> _periods = [
    'Hari Ini (14 Des)',
    'Kemarin',
    '7 Hari Terakhir',
  ];

  final List<double> _hourlySales = const [
    0.14,
    0.16,
    0.22,
    0.20,
    0.72,
    0.90,
    0.66,
    0.42,
    0.34,
  ];
  final List<String> _hourLabels = const [
    '08:00',
    '09:00',
    '10:00',
    '11:00',
    '12:00',
    '13:00',
    '14:00',
    '15:00',
    '16:00',
  ];

  final List<OwnerTopMenuItem> _topMenus = const [
    OwnerTopMenuItem(
      name: 'Kopi Susu Gula Aren',
      summary: '48 Porsi (Rp 864.000)\n85%',
      progress: 0.85,
    ),
    OwnerTopMenuItem(
      name: 'Croissant Butter',
      summary: '32 Porsi (Rp 576.000)\n55%',
      progress: 0.55,
    ),
    OwnerTopMenuItem(
      name: 'Kentang Goreng',
      summary: '24 Porsi (Rp 384.000)\n40%',
      progress: 0.40,
    ),
  ];

  final List<OwnerAuditEntry> _auditLogs = const [
    OwnerAuditEntry(
      icon: Icons.check_rounded,
      iconColor: _greenPositive,
      title: 'Pembayaran Dikonfirmasi',
      detail: 'Order #0412 Meja 04 • Rp 77.000 • Kasir: Budi • 14:22',
    ),
    OwnerAuditEntry(
      icon: Icons.check_rounded,
      iconColor: _greenPositive,
      title: 'Order Selesai',
      detail: 'Order #0411 Meja 02 • Barista: Andi • 14:18',
    ),
    OwnerAuditEntry(
      icon: Icons.warning_amber_rounded,
      iconColor: _amberWarn,
      title: 'Pembatalan (Void)',
      detail: 'Order #0408 Meja 11 • Rp 45.000 • Kasir: Budi (Alasan: Salah input menu) • 13:50',
    ),
  ];

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
        backgroundColor: _navyHeader,
      ),
    );
  }

  String get _omzetText {
    if (_selectedPeriod == 'Kemarin') return 'Rp 3.042.000';
    if (_selectedPeriod == '7 Hari Terakhir') return 'Rp 22.850.000';
    return 'Rp 3.420.000';
  }

  String get _growthText {
    if (_selectedPeriod == 'Kemarin') return '+6.1%';
    if (_selectedPeriod == '7 Hari Terakhir') return '+15.8%';
    return '+12.4%';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildOwnerHeader(),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildOmzetCard(),
                    const SizedBox(height: 10),
                    _buildSecondaryMetricsRow(),
                    const SizedBox(height: 12),
                    _buildSalesChartCard(),
                    const SizedBox(height: 12),
                    _buildTopMenusCard(),
                    const SizedBox(height: 12),
                    _buildAuditLogCard(),
                    const SizedBox(height: 10),
                    _buildLowStockBanner(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildOwnerBottomNav(),
    );
  }

  Widget _buildOwnerHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      color: _navyHeader,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.coffee_rounded,
                  color: Color(0xFFD2863A),
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'KopiKita Owner',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        height: 1.15,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Dashboard Owner | Ringkasan Bisnis',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: Color(0xFFCBD5E1),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: _navyAccent,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedPeriod,
                    isDense: true,
                    dropdownColor: _navyHeader,
                    icon: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                    items: _periods.map((period) {
                      return DropdownMenuItem<String>(
                        value: period,
                        child: Text(period),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => _selectedPeriod = val);
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _navyAccent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.location_on_rounded, size: 13, color: Colors.white),
                    SizedBox(width: 5),
                    Text(
                      'Cabang Sudirman, Jakarta',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: () => _showSnack('Tidak ada notifikasi baru untuk Owner'),
                icon: const Icon(
                  Icons.notifications_none_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 4),
              InkWell(
                onTap: () => _showSnack('Akun Owner: Cabang Sudirman, Jakarta'),
                borderRadius: BorderRadius.circular(20),
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: Colors.white.withValues(alpha: 0.2),
                  child: const Icon(Icons.person_rounded, size: 17, color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOmzetCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _cardWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _borderLight),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Omzet Hari Ini',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: _textMuted,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _omzetText,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: _textDark,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _growthText,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: _greenPositive,
                ),
              ),
              const Text(
                'vs kemarin',
                style: TextStyle(
                  fontSize: 11,
                  color: _textMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSecondaryMetricsRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _cardWhite,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _borderLight),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total Transaksi',
                  style: TextStyle(
                    fontSize: 12,
                    color: _textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '114 Order',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: _textDark,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Selesai: 110 | Batal: 4',
                  style: TextStyle(
                    fontSize: 11,
                    color: _textMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _cardWhite,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _borderLight),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Rata-rata Keranjang',
                  style: TextStyle(
                    fontSize: 12,
                    color: _textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      'Rp 30.000',
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        color: _textDark,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      '/ order',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: _textMuted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSalesChartCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _cardWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Grafik Penjualan Real-time (Hari Ini)',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: _textDark,
                ),
              ),
              Text(
                'Puncak: 12:00 - 14:00',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: _textMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 132,
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _SalesLineChartPainter(
                      values: _hourlySales,
                      lineColor: _navyAccent,
                      fillColor: _navyAccent.withValues(alpha: 0.14),
                    ),
                  ),
                ),
                Positioned(
                  right: 12,
                  bottom: 24,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: _navyAccent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        'Rp 3.42M',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: _textDark,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _hourLabels
                .map(
                  (label) => Text(
                    label,
                    style: const TextStyle(fontSize: 9.5, color: _textMuted),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTopMenusCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _cardWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Menu Terlaris Hari Ini',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              color: _textDark,
            ),
          ),
          const SizedBox(height: 12),
          ..._topMenus.asMap().entries.map((entry) {
            final int rank = entry.key + 1;
            final OwnerTopMenuItem item = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          '$rank. ${item.name}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: _textDark,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        item.summary,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          fontSize: 11.5,
                          height: 1.3,
                          fontWeight: FontWeight.w700,
                          color: _textDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: item.progress,
                      minHeight: 7,
                      backgroundColor: _bgLight,
                      valueColor: const AlwaysStoppedAnimation<Color>(_navyAccent),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildAuditLogCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _cardWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Audit Log & Aktivitas Terbaru',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              color: _textDark,
            ),
          ),
          const SizedBox(height: 10),
          ..._auditLogs.map(
            (log) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(log.icon, size: 15, color: log.iconColor),
                      const SizedBox(width: 6),
                      Text(
                        log.title,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          color: _textDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Padding(
                    padding: const EdgeInsets.only(left: 21),
                    child: Text(
                      log.detail,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: _textMuted,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLowStockBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: _warnBannerBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _warnBannerBorder),
      ),
      child: const Row(
        children: [
          Icon(Icons.warning_amber_rounded, size: 16, color: _amberWarn),
          SizedBox(width: 7),
          Expanded(
            child: Text(
              'Stok Menipis: Susu Oat (Sisa 2 Kotak), Biji Kopi House Blend (Sisa 1.5 Kg)',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: _textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOwnerBottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedNavIndex,
      onTap: (index) {
        setState(() => _selectedNavIndex = index);
        const labels = [
          'Ikhtisar (Owner)',
          'Laporan Detail',
          'Kelola Menu',
          'Audit Log',
        ];
        _showSnack('Menu Owner: ${labels[index]}');
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: _cardWhite,
      selectedItemColor: _navyAccent,
      unselectedItemColor: _textMuted,
      selectedFontSize: 11,
      unselectedFontSize: 11,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: 'Ikhtisar (Owner)',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bar_chart_rounded),
          label: 'Laporan Detail',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.restaurant_menu_rounded),
          label: 'Kelola Menu',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.history_rounded),
          label: 'Audit Log',
        ),
      ],
    );
  }
}

class _SalesLineChartPainter extends CustomPainter {
  const _SalesLineChartPainter({
    required this.values,
    required this.lineColor,
    required this.fillColor,
  });

  final List<double> values;
  final Color lineColor;
  final Color fillColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;

    final double usableHeight = size.height - 14;
    final double stepX = size.width / (values.length - 1);

    final Path linePath = Path();
    final Path areaPath = Path();

    for (int i = 0; i < values.length; i++) {
      final double x = i * stepX;
      final double y = usableHeight - (values[i].clamp(0.0, 1.0) * (usableHeight - 10));
      if (i == 0) {
        linePath.moveTo(x, y);
        areaPath.moveTo(x, usableHeight);
        areaPath.lineTo(x, y);
      } else {
        linePath.lineTo(x, y);
        areaPath.lineTo(x, y);
      }
    }

    areaPath.lineTo((values.length - 1) * stepX, usableHeight);
    areaPath.close();

    canvas.drawPath(areaPath, Paint()..color = fillColor);
    canvas.drawPath(
      linePath,
      Paint()
        ..color = lineColor
        ..strokeWidth = 2.2
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    final Paint dotPaint = Paint()..color = lineColor;
    for (int i = 0; i < values.length; i++) {
      final double x = i * stepX;
      final double y = usableHeight - (values[i].clamp(0.0, 1.0) * (usableHeight - 10));
      canvas.drawCircle(Offset(x, y), 3.2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _SalesLineChartPainter oldDelegate) {
    return oldDelegate.values != values || oldDelegate.lineColor != lineColor;
  }
}