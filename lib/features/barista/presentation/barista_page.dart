import 'package:flutter/material.dart';

class BaristaOrderItem {
  final int qty;
  final String name;
  final String note;

  const BaristaOrderItem({
    required this.qty,
    required this.name,
    this.note = '',
  });
}

enum BaristaQueueStage {
  queued,
  making,
  ready,
  done,
}

class BaristaOrder {
  final String orderId;
  final String tableLabel;
  final String timeLabel;
  final String elapsedLabel;
  final bool isPaid;
  bool isNew;
  final String customerNote;
  final List<BaristaOrderItem> items;
  BaristaQueueStage stage;

  BaristaOrder({
    required this.orderId,
    required this.tableLabel,
    required this.timeLabel,
    required this.elapsedLabel,
    required this.items,
    this.isPaid = true,
    this.isNew = false,
    this.customerNote = '',
    this.stage = BaristaQueueStage.queued,
  });
}

class BaristaPage extends StatefulWidget {
  const BaristaPage({super.key});

  @override
  State<BaristaPage> createState() => _BaristaPageState();
}

class _BaristaPageState extends State<BaristaPage> {
  static const Color _bgDark = Color(0xFF0E161D);
  static const Color _cardDark = Color(0xFF15202A);
  static const Color _cardHighlight = Color(0xFF192632);
  static const Color _borderDark = Color(0xFF283948);
  static const Color _accentCaramel = Color(0xFFD2863A);
  static const Color _noteBrownBg = Color(0xFF2B1E14);
  static const Color _noteBrownBorder = Color(0xFF694626);
  static const Color _greenReady = Color(0xFF1B6B38);
  static const Color _textLight = Color(0xFFF3F6F8);
  static const Color _textSubtle = Color(0xFF9FB0BE);

  int _selectedNavIndex = 0;
  int _selectedStageIndex = 0;
  int _completedToday = 58;

  final List<BaristaOrder> _orders = [
    BaristaOrder(
      orderId: 'ORDER #0412',
      tableLabel: 'MEJA 04',
      timeLabel: '14:22',
      elapsedLabel: '4 mnt lalu',
      isNew: true,
      customerNote: 'Kopi less sugar, croissant tolong dihangatkan dulu.',
      stage: BaristaQueueStage.queued,
      items: const [
        BaristaOrderItem(
          qty: 2,
          name: 'KOPI SUSU GULA AREN',
          note: 'Less sugar, Es sedang',
        ),
        BaristaOrderItem(
          qty: 1,
          name: 'CROISSANT BUTTER',
          note: 'Hangatkan',
        ),
        BaristaOrderItem(
          qty: 1,
          name: 'KENTANG GORENG',
          note: 'Saus sambal pisah',
        ),
      ],
    ),
    BaristaOrder(
      orderId: 'ORDER #0413',
      tableLabel: 'MEJA 09',
      timeLabel: '14:25',
      elapsedLabel: '1 mnt lalu',
      stage: BaristaQueueStage.queued,
      items: const [
        BaristaOrderItem(qty: 1, name: 'Espresso Double'),
        BaristaOrderItem(qty: 1, name: 'Iced Americano'),
      ],
    ),
    BaristaOrder(
      orderId: 'ORDER #0414',
      tableLabel: 'MEJA 02',
      timeLabel: '14:26',
      elapsedLabel: 'baru saja',
      stage: BaristaQueueStage.queued,
      items: const [
        BaristaOrderItem(qty: 1, name: 'Matcha Latte'),
        BaristaOrderItem(qty: 1, name: 'Croissant Butter'),
      ],
    ),
    BaristaOrder(
      orderId: 'ORDER #0410',
      tableLabel: 'MEJA 07',
      timeLabel: '14:15',
      elapsedLabel: '11 mnt lalu',
      stage: BaristaQueueStage.making,
      items: const [
        BaristaOrderItem(qty: 2, name: 'Caramel Latte', note: 'Extra shot'),
      ],
    ),
    BaristaOrder(
      orderId: 'ORDER #0406',
      tableLabel: 'MEJA 01',
      timeLabel: '14:05',
      elapsedLabel: 'siap antar',
      stage: BaristaQueueStage.ready,
      items: const [
        BaristaOrderItem(qty: 1, name: 'Kopi Susu Gula Aren'),
        BaristaOrderItem(qty: 1, name: 'Kentang Goreng'),
      ],
    ),
  ];

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: _cardHighlight,
      ),
    );
  }

  void _startMaking(BaristaOrder order) {
    setState(() {
      order.stage = BaristaQueueStage.making;
      order.isNew = false;
    });
    _showSnack('${order.orderId} (${order.tableLabel}) masuk ke Sedang Dibuat');
  }

  void _markReadyOrDone(BaristaOrder order) {
    setState(() {
      order.isNew = false;
      if (order.stage == BaristaQueueStage.ready) {
        order.stage = BaristaQueueStage.done;
        _completedToday += 1;
        _showSnack('${order.orderId} selesai diantar');
      } else {
        order.stage = BaristaQueueStage.ready;
        _completedToday += 1;
        _showSnack('${order.orderId} siap diantar ke ${order.tableLabel}');
      }
    });
  }

  void _reportIssueDialog() {
    String selectedIssue = 'Susu UHT / Oat habis di Station 1';
    final List<String> issues = [
      'Susu UHT / Oat habis di Station 1',
      'Gula aren / sirup menipis',
      'Croissant / pastry habis',
      'Mesin kopi / grinder perlu pengecekan',
    ];

    showDialog<void>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: _cardDark,
              title: const Text(
                'Lapor Stok Habis / Kendala',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: _textLight,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: issues.map((item) {
                  return RadioListTile<String>(
                    value: item,
                    groupValue: selectedIssue,
                    activeColor: _accentCaramel,
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      item,
                      style: const TextStyle(fontSize: 12.5, color: _textLight),
                    ),
                    onChanged: (val) {
                      if (val != null) {
                        setDialogState(() => selectedIssue = val);
                      }
                    },
                  );
                }).toList(),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Batal', style: TextStyle(color: _textSubtle)),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _showSnack('Laporan terkirim ke Kasir & Inventory: $selectedIssue');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _accentCaramel,
                    foregroundColor: Colors.white,
                    elevation: 0,
                  ),
                  child: const Text('Kirim Laporan'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  List<BaristaOrder> _ordersForStage(BaristaQueueStage stage) {
    return _orders.where((o) => o.stage == stage).toList();
  }

  @override
  Widget build(BuildContext context) {
    final List<BaristaOrder> queuedList = _ordersForStage(BaristaQueueStage.queued);
    final List<BaristaOrder> makingList = _ordersForStage(BaristaQueueStage.making);
    final List<BaristaOrder> readyList = _ordersForStage(BaristaQueueStage.ready);
    final List<BaristaOrder> doneList = _ordersForStage(BaristaQueueStage.done);

    final int activeCount = queuedList.length + makingList.length + readyList.length;

    final List<BaristaOrder> currentList;
    if (_selectedStageIndex == 0) {
      currentList = queuedList;
    } else if (_selectedStageIndex == 1) {
      currentList = makingList;
    } else if (_selectedStageIndex == 2) {
      currentList = readyList;
    } else {
      currentList = doneList;
    }

    return Scaffold(
      backgroundColor: _bgDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildBaristaHeader(),
              const SizedBox(height: 12),
              _buildStatsBar(activeCount),
              const SizedBox(height: 8),
              _buildRbacBadge(),
              const SizedBox(height: 14),
              _buildStageTabs(
                queuedCount: queuedList.length,
                makingCount: makingList.length,
                readyCount: readyList.length,
              ),
              const SizedBox(height: 14),
              if (currentList.isEmpty)
                _buildEmptyStageCard()
              else
                ...currentList.asMap().entries.map((entry) {
                  final int idx = entry.key;
                  final BaristaOrder order = entry.value;
                  final bool isPrimaryFeatured =
                      _selectedStageIndex == 0 && idx == 0 && order.isNew;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: isPrimaryFeatured
                        ? _buildFeaturedOrderCard(order)
                        : _buildCompactOrderCard(order),
                  );
                }),
              const SizedBox(height: 4),
              _buildReportIssueButton(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBaristaBottomNav(),
    );
  }

  Widget _buildBaristaHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: _cardDark,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: _borderDark),
          ),
          child: const Icon(
            Icons.coffee_rounded,
            color: _accentCaramel,
            size: 22,
          ),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'KopiKita Barista',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: _textLight,
                  height: 1.15,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Layar Dapur & Barista | Cabang Sudirman',
                style: TextStyle(
                  fontSize: 11.5,
                  color: _textSubtle,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            color: _cardDark,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: _borderDark),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.circle, size: 8, color: Color(0xFF4ADE80)),
              SizedBox(width: 6),
              Text(
                'Barista: Andi • Station 1',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: _textLight,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatsBar(int activeCount) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: _cardDark,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _borderDark),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.format_list_bulleted_rounded, size: 15, color: _textSubtle),
          const SizedBox(width: 6),
          Text(
            'Antrean Aktif: $activeCount Pesanan',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: _textLight,
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            width: 1,
            height: 14,
            color: _borderDark,
          ),
          Text(
            'Selesai Hari Ini: $_completedToday',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: _textLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRbacBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 12),
      decoration: BoxDecoration(
        color: _cardDark.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _borderDark.withValues(alpha: 0.7)),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.lock_rounded, size: 13, color: _accentCaramel),
          SizedBox(width: 6),
          Text(
            'Akses Terbatas (RBAC): Barista • Mode Produksi',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: _textSubtle,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStageTabs({
    required int queuedCount,
    required int makingCount,
    required int readyCount,
  }) {
    final List<String> titles = [
      'Antrean Masak\n($queuedCount)',
      'Sedang Dibuat\n($makingCount)',
      'Siap Diambil\n($readyCount)',
      'Riwayat\nSelesai',
    ];

    return Row(
      children: List.generate(titles.length, (index) {
        final bool active = _selectedStageIndex == index;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: index == titles.length - 1 ? 0 : 6),
            child: InkWell(
              onTap: () => setState(() => _selectedStageIndex = index),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 4),
                decoration: BoxDecoration(
                  color: active ? _cardHighlight : _cardDark,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: active ? _accentCaramel : _borderDark,
                    width: active ? 1.5 : 1,
                  ),
                ),
                child: Text(
                  titles[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.25,
                    fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                    color: active ? _textLight : _textSubtle,
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildFeaturedOrderCard(BaristaOrder order) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _cardHighlight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _accentCaramel, width: 1.4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${order.orderId} • ${order.tableLabel}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: _accentCaramel,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _accentCaramel.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: _accentCaramel.withValues(alpha: 0.6)),
                ),
                child: const Text(
                  'ANTREAN BARU',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    color: _accentCaramel,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            'LUNAS • ${order.timeLabel} (${order.elapsedLabel})',
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: _textLight,
            ),
          ),
          const SizedBox(height: 3),
          const Row(
            children: [
              Icon(Icons.check_circle_rounded, size: 14, color: Color(0xFF4ADE80)),
              SizedBox(width: 5),
              Text(
                'Pembayaran Terverifikasi',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4ADE80),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...order.items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${item.qty}x  ${item.name}',
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                      color: _textLight,
                    ),
                  ),
                  if (item.note.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(left: 22, top: 2),
                      child: Text(
                        '• ${item.note}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: _textSubtle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (order.customerNote.isNotEmpty) ...[
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: _noteBrownBg,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: _noteBrownBorder),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    size: 15,
                    color: _accentCaramel,
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      'Catatan: ${order.customerNote}',
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFF3D5B5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: OutlinedButton.icon(
                    onPressed: () => _startMaking(order),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _textLight,
                      backgroundColor: _cardDark,
                      side: const BorderSide(color: _borderDark),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    icon: const Icon(Icons.coffee_maker_rounded, size: 16),
                    label: const Text(
                      'Mulai Buat',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: 40,
                  child: ElevatedButton.icon(
                    onPressed: () => _markReadyOrDone(order),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _greenReady,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    icon: const Icon(Icons.check_rounded, size: 16),
                    label: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            'SELESAI / SIAP DIANTAR',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.notifications_active_rounded, size: 14),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCompactOrderCard(BaristaOrder order) {
    final bool canStart = order.stage == BaristaQueueStage.queued;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _cardDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _borderDark),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${order.orderId} • ${order.tableLabel}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: _textLight,
                  ),
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: _textSubtle, size: 20),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            'LUNAS • ${order.timeLabel} (${order.elapsedLabel})',
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: _textSubtle,
            ),
          ),
          const SizedBox(height: 8),
          ...order.items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: Text(
                '${item.qty}x ${item.name}',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: _textLight,
                ),
              ),
            ),
          ),
          if (order.stage != BaristaQueueStage.done) ...[
            const SizedBox(height: 10),
            SizedBox(
              height: 36,
              child: canStart
                  ? OutlinedButton.icon(
                      onPressed: () => _startMaking(order),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _textLight,
                        backgroundColor: _cardHighlight,
                        side: const BorderSide(color: _borderDark),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      icon: const Icon(Icons.coffee_maker_rounded, size: 15),
                      label: const Text(
                        'Mulai Buat',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                      ),
                    )
                  : ElevatedButton.icon(
                      onPressed: () => _markReadyOrDone(order),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _greenReady,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      icon: const Icon(Icons.check_rounded, size: 15),
                      label: Text(
                        order.stage == BaristaQueueStage.ready
                            ? 'Tandai Sudah Diantar'
                            : 'SELESAI / SIAP DIANTAR',
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEmptyStageCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _cardDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _borderDark),
      ),
      child: const Text(
        'Belum ada pesanan pada tahap ini.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 12.5, color: _textSubtle),
      ),
    );
  }

  Widget _buildReportIssueButton() {
    return SizedBox(
      height: 40,
      child: OutlinedButton.icon(
        onPressed: _reportIssueDialog,
        style: OutlinedButton.styleFrom(
          foregroundColor: _textLight,
          backgroundColor: _cardDark,
          side: const BorderSide(color: _borderDark),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        icon: const Icon(Icons.warning_amber_rounded, size: 16, color: _accentCaramel),
        label: const Text(
          'Lapor Stok Habis / Kendala',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  Widget _buildBaristaBottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedNavIndex,
      onTap: (index) {
        setState(() => _selectedNavIndex = index);
        const labels = [
          'Layar Antrean (Barista)',
          'Riwayat Masak',
          'Cek Stok Bahan',
        ];
        if (index == 1) {
          setState(() => _selectedStageIndex = 3);
        }
        _showSnack('Tab Barista: ${labels[index]}');
      },
      backgroundColor: _cardDark,
      selectedItemColor: _textLight,
      unselectedItemColor: _textSubtle,
      selectedFontSize: 11,
      unselectedFontSize: 11,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.format_list_bulleted_rounded),
          label: 'Layar Antrean (Barista)',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.history_rounded),
          label: 'Riwayat Masak',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.inventory_2_outlined),
          label: 'Cek Stok Bahan',
        ),
      ],
    );
  }
}