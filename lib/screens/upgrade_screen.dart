import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../services/progress_store.dart';
import '../widgets/retro/gach_bong_background.dart';

class UpgradeScreen extends StatefulWidget {
  final ProgressStore store;

  const UpgradeScreen({super.key, required this.store});

  @override
  State<UpgradeScreen> createState() => _UpgradeScreenState();
}

class _UpgradeScreenState extends State<UpgradeScreen> {
  static const _defs = [
    (UpgradeKind.shelf, '🪵', 'Kệ hàng', 'Thêm 2 giây mỗi khách (mỗi cấp)'),
    (UpgradeKind.sign, '🪧', 'Biển hiệu', 'Gắn sao danh dự lên biển hiệu'),
    (UpgradeKind.counter, '🧾', 'Quầy thu ngân', 'Thêm 10% xu mỗi ca (mỗi cấp)'),
  ];

  @override
  void initState() {
    super.initState();
    debugPrint('[PAGE] init: UpgradeScreen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: GameColors.paper,
        foregroundColor: GameColors.primary,
        elevation: 0,
        centerTitle: true,
        title: const Text('Nâng cấp tiệm',
            style: TextStyle(
                fontFamily: 'serif',
                fontSize: 21,
                fontWeight: FontWeight.w800)),
        shape: const Border(
            bottom: BorderSide(color: GameColors.woodDark, width: 3)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(5),
          child: Container(height: 5, color: GameColors.wood),
        ),
      ),
      body: GachBongBackground(
        child: LayoutBuilder(builder: (context, constraints) {
          final scale = uiScaleFor(constraints.biggest);
          return ListView(
            padding: EdgeInsets.all(14 * scale),
            children: [
              _coinsBanner(scale),
              SizedBox(height: 12 * scale),
              for (final d in _defs) ...[
                _upgradeCard(d.$1, d.$2, d.$3, d.$4, scale),
                SizedBox(height: 12 * scale),
              ],
            ],
          );
        }),
      ),
    );
  }

  Widget _coinsBanner(double scale) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16 * scale, vertical: 12 * scale),
      decoration: BoxDecoration(
        color: GameColors.paper,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: GameColors.woodDark, width: 2),
      ),
      child: Row(
        children: [
          Text('🪙', style: TextStyle(fontSize: 22 * scale)),
          SizedBox(width: 8 * scale),
          Text('Bạn có ${widget.store.coins} xu',
              style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 18 * scale,
                  fontWeight: FontWeight.w800,
                  color: GameColors.primary)),
        ],
      ),
    );
  }

  Widget _upgradeCard(
      String kind, String emoji, String name, String desc, double scale) {
    final level = widget.store.upgradeLevel(kind);
    final maxed = level >= upgradeMaxLevel;
    final cost = widget.store.upgradeCost(kind);
    final canBuy = !maxed && widget.store.coins >= cost;
    return Container(
      padding: EdgeInsets.all(12 * scale),
      decoration: BoxDecoration(
        color: GameColors.paper,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: GameColors.wood, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(emoji, style: TextStyle(fontSize: 26 * scale)),
              SizedBox(width: 8 * scale),
              Expanded(
                child: Text(name,
                    style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 18 * scale,
                        fontWeight: FontWeight.w800,
                        color: GameColors.primary)),
              ),
              _levelDots(level, scale),
            ],
          ),
          SizedBox(height: 4 * scale),
          Text(desc, style: TextStyle(fontSize: 13 * scale, color: GameColors.dim)),
          SizedBox(height: 10 * scale),
          Row(
            children: [
              Expanded(
                child: Text(
                  maxed ? 'Đã tối đa' : 'Cấp ${level + 1}/$upgradeMaxLevel · $cost xu',
                  style: TextStyle(
                      fontSize: 14 * scale, fontWeight: FontWeight.w700),
                ),
              ),
              SizedBox(
                width: 130 * scale,
                height: 40 * scale,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: canBuy ? GameColors.brick : Colors.grey,
                    foregroundColor: GameColors.paper,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: canBuy ? () => _buy(kind) : null,
                  child: Text(maxed ? 'Xong' : 'Nâng cấp',
                      style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 15 * scale,
                          fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _levelDots(int level, double scale) {
    return Row(
      children: [
        for (var i = 0; i < upgradeMaxLevel; i++)
          Container(
            margin: EdgeInsets.only(left: 4 * scale),
            width: 12 * scale,
            height: 12 * scale,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: i < level ? GameColors.brick : GameColors.cream,
              border: Border.all(color: GameColors.woodDark, width: 1.5),
            ),
          ),
      ],
    );
  }

  Future<void> _buy(String kind) async {
    final ok = await widget.store.upgrade(kind);
    if (!mounted) return;
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(ok ? 'Nâng cấp thành công!' : 'Không đủ xu rồi!'),
      duration: const Duration(seconds: 1),
    ));
  }
}
