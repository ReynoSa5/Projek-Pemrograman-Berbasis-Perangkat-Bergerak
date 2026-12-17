import 'package:flutter/material.dart';

class MenuItemData {
  final String id;
  final String name;
  final String category;
  final String description;
  final int price;
  final IconData icon;

  const MenuItemData({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.icon,
  });
}

class MenuPage extends StatefulWidget {
  const MenuPage({
    super.key,
    this.tableLabel = 'MEJA 04',
    this.initialCategory = 'Semua',
  });

  final String tableLabel;
  final String initialCategory;

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  static const Color _bgCream = Color(0xFFFBF8F5);
  static const Color _cardWhite = Color(0xFFFFFFFF);
  static const Color _accentCaramel = Color(0xFFD2863A);
  static const Color _softPeach = Color(0xFFFDF3E7);
  static const Color _borderSoft = Color(0xFFEAE3DA);
  static const Color _textDark = Color(0xFF231914);
  static const Color _textMuted = Color(0xFF6F635B);

  final List<String> _categories = ['Semua', 'Kopi', 'Non-Kopi', 'Makanan'];
  late String _selectedCategory;
  final Map<String, int> _cartQty = {};

  final List<MenuItemData> _menus = const [
    MenuItemData(
      id: 'm1',
      name: 'Kopi Susu Gula Aren',
      category: 'Kopi',
      description: 'Espresso blend house, susu segar dingin, dan gula aren asli.',
      price: 22000,
      icon: Icons.coffee_rounded,
    ),
    MenuItemData(
      id: 'm2',
      name: 'Caramel Latte',
      category: 'Kopi',
      description: 'Lembutnya steamed milk berpadu espresso dan saus karamel.',
      price: 26000,
      icon: Icons.local_cafe_rounded,
    ),
    MenuItemData(
      id: 'm3',
      name: 'Matcha Cream Latte',
      category: 'Non-Kopi',
      description: 'Matcha pilihan dengan lapisan cream gurih yang ringan.',
      price: 25000,
      icon: Icons.emoji_food_beverage_rounded,
    ),
    MenuItemData(
      id: 'm4',
      name: 'Butter Croissant',
      category: 'Makanan',
      description: 'Pastry renyah di luar dan lembut berlapis di dalam.',
      price: 19000,
      icon: Icons.bakery_dining_rounded,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = _categories.contains(widget.initialCategory)
        ? widget.initialCategory
        : 'Semua';
  }

  String _formatRupiah(int amount) {
    final s = amount.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return 'Rp ${buf.toString()}';
  }

  void _changeQty(String id, int delta) {
    setState(() {
      final next = (_cartQty[id] ?? 0) + delta;
      if (next <= 0) {
        _cartQty.remove(id);
      } else {
        _cartQty[id] = next;
      }
    });
  }

  int get _totalItems => _cartQty.values.fold(0, (a, b) => a + b);

  int get _totalPrice {
    int total = 0;
    for (final item in _menus) {
      final qty = _cartQty[item.id] ?? 0;
      total += item.price * qty;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedCategory == 'Semua'
        ? _menus
        : _menus.where((m) => m.category == _selectedCategory).toList();

    return Scaffold(
      backgroundColor: _bgCream,
      appBar: AppBar(
        backgroundColor: _bgCream,
        surfaceTintColor: Colors.transparent,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Daftar Menu',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: _textDark,
              ),
            ),
            Text(
              'Sesi aktif • ${widget.tableLabel}',
              style: const TextStyle(fontSize: 12, color: _textMuted),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final active = cat == _selectedCategory;
                return ChoiceChip(
                  label: Text(cat),
                  selected: active,
                  selectedColor: _accentCaramel,
                  backgroundColor: _cardWhite,
                  labelStyle: TextStyle(
                    color: active ? Colors.white : _textDark,
                    fontWeight: FontWeight.w600,
                  ),
                  side: BorderSide(color: active ? _accentCaramel : _borderSoft),
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
              itemCount: filtered.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = filtered[index];
                final qty = _cartQty[item.id] ?? 0;
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _cardWhite,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: _borderSoft),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: _softPeach,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(item.icon, color: _accentCaramel, size: 28),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.name,
                              style: const TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: _textDark,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                color: _textMuted,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              _formatRupiah(item.price),
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                color: _accentCaramel,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (qty == 0)
                        ElevatedButton(
                          onPressed: () => _changeQty(item.id, 1),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _accentCaramel,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            '+ Tambah',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        )
                      else
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: () => _changeQty(item.id, -1),
                              icon: const Icon(Icons.remove_circle_outline),
                              color: _textDark,
                            ),
                            Text(
                              '$qty',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                color: _textDark,
                              ),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: () => _changeQty(item.id, 1),
                              icon: const Icon(Icons.add_circle),
                              color: _accentCaramel,
                            ),
                          ],
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: _totalItems == 0
          ? null
          : SafeArea(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: const BoxDecoration(
                  color: _cardWhite,
                  border: Border(top: BorderSide(color: _borderSoft)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$_totalItems item dipilih',
                            style: const TextStyle(
                              fontSize: 12,
                              color: _textMuted,
                            ),
                          ),
                          Text(
                            _formatRupiah(_totalPrice),
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: _textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Ringkasan $_totalItems item (${_formatRupiah(_totalPrice)}) siap diproses',
                            ),
                          ),
                        );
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
                        'Lihat Pesanan',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}