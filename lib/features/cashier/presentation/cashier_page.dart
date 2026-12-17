import 'package:flutter/material.dart';

class CashierOrderItem {
  final int qty;
  final String name;
  final String note;
  final int unitPrice;

  const CashierOrderItem({
    required this.qty,
    required this.name,
    required this.note,
    required this.unitPrice,
  });

  int get subtotal => qty * unitPrice;
}

class CashierOrder {
  final String orderId;
  final String tableLabel;
  final String timeLabel;
  final String sourceLabel;
  final String statusLabel;
  final String customerNote;
  final List<CashierOrderItem> items;

  const CashierOrder({
    required this.orderId,
    required this.tableLabel,
    required this.timeLabel,
    required this.sourceLabel,
    required this.statusLabel,
    required this.customerNote,
    required this.items,
  });

  int get subtotal => items.fold(0, (sum, item) => sum + item.subtotal);
  int get taxPb1 => (subtotal * 0.10).round();
  int get totalBill => subtotal + taxPb1;
}

class CashierPage extends StatefulWidget {
  const CashierPage({super.key});

  @override
  State<CashierPage> createState() => _CashierPageState();
}

class _CashierPageState extends State<CashierPage> {
  static const Color _bgCream = Color(0xFFFBF8F5);
  static const Color _cardWhite = Color(0xFFFFFFFF);
  static const Color _espressoDark = Color(0xFF2C1810);
  static const Color _accentCaramel = Color(0xFFD2863A);
  static const Color _softPeach = Color(0xFFFDF3E7);
  static const Color _borderSoft = Color(0xFFE6DDD2);
  static const Color _textDark = Color(0xFF231914);
  static const Color _textMuted = Color(0xFF6F635B);
  static const Color _greenPaid = Color(0xFF1F6E3A);
  static const Color _redVoid = Color(0xFFC62828);

  int _selectedNavIndex = 0;
  int _selectedQueueTab = 0;
  String _paymentMethod = 'cash'; // 'cash' | 'qris'
  int _cashReceived = 100000;
  int _waitingCount = 4;
  int _paidTodayCount = 42;
  int _shiftRevenue = 1240000;

  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final CashierOrder _activeOrder = const CashierOrder(
    orderId: 'Order #0412',
    tableLabel: 'MEJA 04',
    timeLabel: '14:20 WIB',
    sourceLabel: 'Self-Order',
    statusLabel: 'MENUNGGU PEMBAYARAN',
    customerNote: 'Less sugar untuk kopi, saus dipisah',
    items: [
      CashierOrderItem(
        qty: 2,
        name: 'Kopi Susu Gula Aren',
        note: 'Less sugar, es sedang',
        unitPrice: 18000,
      ),
      CashierOrderItem(
        qty: 1,
        name: 'Croissant Butter',
        note: '',
        unitPrice: 18000,
      ),
      CashierOrderItem(
        qty: 1,
        name: 'Kentang Goreng',
        note: 'Pedas sedang',
        unitPrice: 16000,
      ),
    ],
  );

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _formatRp(int amount) {
    final bool negative = amount < 0;
    final String digits = amount.abs().toString();
    final StringBuffer buf = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buf.write('.');
      buf.write(digits[i]);
    }
    return '${negative ? '-' : ''}Rp ${buf.toString()}';
  }

  void _showMsg(String text) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        behavior: SnackBarBehavior.floating,
        backgroundColor: _textDark,
      ),
    );
  }

  void _confirmPaid() {
    final int total = _activeOrder.totalBill;
    if (_paymentMethod == 'cash' && _cashReceived < total) {
      _showMsg('Nominal tunai masih kurang dari total tagihan (${_formatRp(total)})');
      return;
    }

    final int change = _paymentMethod == 'cash' ? _cashReceived - total : 0;
    setState(() {
      if (_waitingCount > 0) _waitingCount -= 1;
      _paidTodayCount += 1;
      _shiftRevenue += total;
    });

    _showMsg(
      _paymentMethod == 'cash'
          ? 'Lunas! Kembalian ${_formatRp(change)} • Struk dicetak'
          : 'Pembayaran QRIS terkonfirmasi • Struk dicetak',
    );
  }

  @override
  Widget build(BuildContext context) {
    final int totalBill = _activeOrder.totalBill;
    final int changeAmount = _cashReceived - totalBill;
    final bool matchesSearch = _searchQuery.trim().isEmpty ||
        '${_activeOrder.orderId} ${_activeOrder.tableLabel} kopi gula aren croissant kentang'
            .toLowerCase()
            .contains(_searchQuery.trim().toLowerCase());

    return Scaffold(
      backgroundColor: _bgCream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildTopCashierHeader(),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildSummaryMetricsRow(),
                    const SizedBox(height: 12),
                    _buildSearchRow(),
                    const SizedBox(height: 14),
                    const Text(
                      'Antrean Pesanan',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: _textDark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildQueueTabs(),
                    const SizedBox(height: 10),
                    if (_selectedQueueTab != 0)
                      _buildSecondaryTabPlaceholder()
                    else if (!matchesSearch)
                      _buildEmptySearchCard()
                    else
                      _buildActiveOrderCard(totalBill, changeAmount),
                    const SizedBox(height: 12),
                    _buildAuditFooter(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildCashierBottomNav(),
    );
  }

  Widget _buildTopCashierHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      color: _espressoDark,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            ),
            child: const Icon(
              Icons.coffee_rounded,
              color: Color(0xFFE7B37C),
              size: 22,
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'KopiKita Kasir',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.15,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Dashboard Kasir | Cabang Sudirman',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: Color(0xFFD9C7B8),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.circle, size: 8, color: Color(0xFF4ADE80)),
                    SizedBox(width: 5),
                    Text(
                      'Kasir: Budi S. • Shift Pagi',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2),
                Text(
                  'Sesi Aktif; Terproteksi Audit Log',
                  style: TextStyle(
                    fontSize: 9.5,
                    color: Color(0xFFD9C7B8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryMetricsRow() {
    return Row(
      children: [
        Expanded(
          child: _MetricBox(
            label: 'Menunggu Bayar:',
            value: '$_waitingCount',
            borderColor: _borderSoft,
            bgColor: _cardWhite,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _MetricBox(
            label: 'Total Lunas Hari Ini:',
            value: '$_paidTodayCount',
            borderColor: _borderSoft,
            bgColor: _cardWhite,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _MetricBox(
            label: 'Ringkasan Shift:',
            value: _formatRp(_shiftRevenue),
            borderColor: _borderSoft,
            bgColor: _cardWhite,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchRow() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _searchController,
            onChanged: (val) => setState(() => _searchQuery = val),
            style: const TextStyle(fontSize: 13, color: _textDark),
            decoration: InputDecoration(
              isDense: true,
              hintText: 'Cari nomor meja, order ID, atau nama...',
              hintStyle: const TextStyle(fontSize: 12.5, color: _textMuted),
              prefixIcon: const Icon(Icons.search_rounded, size: 19, color: _textMuted),
              suffixIcon: _searchQuery.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close_rounded, size: 17, color: _textMuted),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                    ),
              filled: true,
              fillColor: _cardWhite,
              contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: _borderSoft),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: _accentCaramel),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Material(
          color: _cardWhite,
          borderRadius: BorderRadius.circular(10),
          child: InkWell(
            onTap: () => _showMsg('Filter antrean: Semua meja & self-order'),
            borderRadius: BorderRadius.circular(10),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: _borderSoft),
              ),
              child: const Icon(Icons.tune_rounded, size: 19, color: _textDark),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQueueTabs() {
    final List<String> tabs = [
      'Menunggu Pembayaran ($_waitingCount)',
      'Lunas / Diproses (12)',
      'Selesai (26)',
    ];

    return Row(
      children: List.generate(tabs.length, (index) {
        final bool active = _selectedQueueTab == index;
        return Expanded(
          child: InkWell(
            onTap: () => setState(() => _selectedQueueTab = index),
            child: Container(
              padding: const EdgeInsets.only(bottom: 8, top: 4),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: active ? _accentCaramel : _borderSoft,
                    width: active ? 2.5 : 1,
                  ),
                ),
              ),
              child: Text(
                tabs[index],
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                  color: active ? _textDark : _textMuted,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildSecondaryTabPlaceholder() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _cardWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _borderSoft),
      ),
      child: Column(
        children: [
          const Icon(Icons.receipt_long_rounded, color: _accentCaramel, size: 28),
          const SizedBox(height: 8),
          Text(
            _selectedQueueTab == 1
                ? '12 pesanan sedang diproses / sudah lunas di shift pagi.'
                : '26 pesanan telah selesai dilayani hari ini.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: _textMuted),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptySearchCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _cardWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _borderSoft),
      ),
      child: const Text(
        'Tidak ada pesanan yang cocok dengan pencarian.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 13, color: _textMuted),
      ),
    );
  }

  Widget _buildActiveOrderCard(int totalBill, int changeAmount) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _cardWhite,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _accentCaramel.withValues(alpha: 0.55)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${_activeOrder.orderId} • ${_activeOrder.tableLabel}',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: _textDark,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '${_activeOrder.timeLabel} • ${_activeOrder.sourceLabel}',
            style: const TextStyle(fontSize: 12, color: _textMuted),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: _softPeach,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: _accentCaramel.withValues(alpha: 0.4)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.warning_amber_rounded, size: 14, color: _accentCaramel),
                  const SizedBox(width: 5),
                  Text(
                    _activeOrder.statusLabel,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: _textDark,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: _borderSoft),
          const SizedBox(height: 10),
          ..._activeOrder.items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 26,
                    child: Text(
                      '${item.qty}x',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: _textDark,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: _textDark,
                          ),
                        ),
                        if (item.note.isNotEmpty)
                          Text(
                            item.note,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: _textMuted,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _formatRp(item.subtotal),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: _textDark,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Catatan: ${_activeOrder.customerNote}',
            style: const TextStyle(fontSize: 12, color: _textMuted),
          ),
          const SizedBox(height: 10),
          const Divider(height: 1, color: _borderSoft),
          const SizedBox(height: 10),
          _buildSummaryLine('Subtotal', _formatRp(_activeOrder.subtotal), bold: false),
          const SizedBox(height: 4),
          _buildSummaryLine('Pajak (PB1 10%)', _formatRp(_activeOrder.taxPb1), bold: false),
          const SizedBox(height: 6),
          _buildSummaryLine('Total Tagihan', _formatRp(totalBill), bold: true, large: true),
          const SizedBox(height: 14),
          const Text(
            'PILIH METODE PEMBAYARAN',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: _textMuted,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _PaymentMethodButton(
                  icon: Icons.payments_rounded,
                  label: 'Tunai / Cash',
                  selected: _paymentMethod == 'cash',
                  onTap: () => setState(() => _paymentMethod = 'cash'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _PaymentMethodButton(
                  icon: Icons.qr_code_2_rounded,
                  label: 'QRIS / E-Wallet',
                  selected: _paymentMethod == 'qris',
                  onTap: () => setState(() => _paymentMethod = 'qris'),
                ),
              ),
            ],
          ),
          if (_paymentMethod == 'cash') ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _bgCream,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: _borderSoft),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Tunai Diterima:',
                              style: TextStyle(fontSize: 11, color: _textMuted),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _formatRp(_cashReceived),
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: _textDark,
                              ),
                            ),
                          ],
                        ),
                      ),
                      _QuickAmountChip(
                        label: '+Rp50k',
                        onTap: () => setState(() => _cashReceived += 50000),
                      ),
                      const SizedBox(width: 6),
                      _QuickAmountChip(
                        label: '+Rp100k',
                        onTap: () => setState(() => _cashReceived += 100000),
                      ),
                      const SizedBox(width: 6),
                      _QuickAmountChip(
                        label: 'Uang Pas',
                        onTap: () => setState(() => _cashReceived = totalBill),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Divider(height: 1, color: _borderSoft),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Kembalian:',
                        style: TextStyle(fontSize: 12.5, color: _textMuted),
                      ),
                      Text(
                        _formatRp(changeAmount),
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: changeAmount < 0 ? _redVoid : _textDark,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),
          SizedBox(
            height: 44,
            child: ElevatedButton.icon(
              onPressed: _confirmPaid,
              style: ElevatedButton.styleFrom(
                backgroundColor: _greenPaid,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.check_rounded, size: 18),
              label: const Text(
                'KONFIRMASI LUNAS & CETAK STRUK',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _showMsg('Pesanan ${_activeOrder.orderId} dibatalkan (Void)'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _redVoid,
                    side: const BorderSide(color: Color(0xFFEF9A9A)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: const Icon(Icons.delete_outline_rounded, size: 17),
                  label: const Text(
                    'Batal / Void Pesanan',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _showMsg('Membuka preview bill ${_activeOrder.orderId}'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _textDark,
                    side: const BorderSide(color: _borderSoft),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: const Icon(Icons.print_rounded, size: 17),
                  label: const Text(
                    'Cetak Preview Bill',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryLine(
    String label,
    String value, {
    required bool bold,
    bool large = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: large ? 14 : 12.5,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
            color: bold ? _textDark : _textMuted,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: large ? 15 : 13,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w700,
            color: _textDark,
          ),
        ),
      ],
    );
  }

  Widget _buildAuditFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: _softPeach.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _borderSoft),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.lock_rounded, size: 13, color: _textMuted),
          SizedBox(width: 5),
          Flexible(
            child: Text(
              'Role: Kasir Terverifikasi | Setiap transaksi dicatat dalam Audit Log: Kasir #002',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: _textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCashierBottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedNavIndex,
      onTap: (index) {
        setState(() => _selectedNavIndex = index);
        const labels = ['Antrean (Kasir)', 'Riwayat', 'Stok Menu', 'Laporan'];
        _showMsg('Menu Kasir: ${labels[index]}');
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: _cardWhite,
      selectedItemColor: _espressoDark,
      unselectedItemColor: _textMuted,
      selectedFontSize: 11.5,
      unselectedFontSize: 11.5,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.receipt_long_rounded),
          label: 'Antrean (Kasir)',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.history_rounded),
          label: 'Riwayat',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.inventory_2_outlined),
          label: 'Stok Menu',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.assessment_outlined),
          label: 'Laporan',
        ),
      ],
    );
  }
}

class _MetricBox extends StatelessWidget {
  const _MetricBox({
    required this.label,
    required this.value,
    required this.borderColor,
    required this.bgColor,
  });

  final String label;
  final String value;
  final Color borderColor;
  final Color bgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10.5,
              color: Color(0xFF6F635B),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: Color(0xFF231914),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentMethodButton extends StatelessWidget {
  const _PaymentMethodButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? const Color(0xFFFDF3E7) : Colors.white,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: selected ? const Color(0xFFD2863A) : const Color(0xFFE6DDD2),
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 17,
                color: selected ? const Color(0xFFD2863A) : const Color(0xFF231914),
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF231914),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickAmountChip extends StatelessWidget {
  const _QuickAmountChip({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0xFFE6DDD2)),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: Color(0xFF231914),
          ),
        ),
      ),
    );
  }
}