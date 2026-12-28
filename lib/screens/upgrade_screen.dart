import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../models/shop_cosmetic.dart';
import '../services/progress_store.dart';
import '../widgets/coin_icon.dart';
import '../widgets/anim/unlock_stamp.dart';
import '../widgets/retro/gach_bong_background.dart';
import '../l10n/strings.dart';

class UpgradeScreen extends StatefulWidget {
  final ProgressStore store;

  const UpgradeScreen({super.key, required this.store});

  @override
  State<UpgradeScreen> createState() => _UpgradeScreenState();
}

class _UpgradeScreenState extends State<UpgradeScreen> {
  List<(String, String, String, String)> get _defs => [
    (UpgradeKind.shelf, '🪵', s.upShelfName, s.upShelfDesc),
    (UpgradeKind.sign, '🪧', s.upSignName, s.upSignDesc),
    (UpgradeKind.counter, '🧾', s.upCounterName, s.upCounterDesc),
  ];


  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: GameColors.paper,
          foregroundColor: GameColors.primary,
          elevation: 0,
          centerTitle: true,
          title: Text(s.upgradeTitle,
              style: const TextStyle(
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
            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    14 * scale,
                    12 * scale,
                    14 * scale,
                    0,
                  ),
                  child: Column(
                    children: [
                      _coinsBanner(scale),
                      SizedBox(height: 10 * scale),
                      Container(
                        decoration: BoxDecoration(
                          color: GameColors.paper,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: GameColors.wood,
                            width: 1.8,
                          ),
                        ),
                        child: TabBar(
                          indicatorSize: TabBarIndicatorSize.tab,
                          dividerColor: Colors.transparent,
                          indicator: BoxDecoration(
                            color: GameColors.primary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          labelColor: GameColors.paper,
                          unselectedLabelColor: GameColors.woodDark,
                          labelStyle: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 14.5 * scale,
                            fontWeight: FontWeight.w800,
                          ),
                          unselectedLabelStyle: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 14.5 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                          tabs: const [
                            Tab(text: 'Nâng cấp'),
                            Tab(text: 'Trang trí'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8 * scale),
                Expanded(
                  child: TabBarView(
                    children: [
                      // Trang 1: 3 nâng cấp chỉ số
                      ListView(
                        padding: EdgeInsets.fromLTRB(
                          14 * scale,
                          6 * scale,
                          14 * scale,
                          16 * scale,
                        ),
                        children: [
                          for (final d in _defs) ...[
                            _upgradeCard(d.$1, d.$2, d.$3, d.$4, scale),
                            SizedBox(height: 12 * scale),
                          ],
                        ],
                      ),
                      // Trang 2: Màu gạch bông & 4 món decor
                      ListView(
                        padding: EdgeInsets.fromLTRB(
                          14 * scale,
                          6 * scale,
                          14 * scale,
                          16 * scale,
                        ),
                        children: [
                          _tileThemeCard(scale),
                          SizedBox(height: 12 * scale),
                          for (final item in ShopCosmetics.decorItems) ...[
                            _decorCard(item, scale),
                            SizedBox(height: 10 * scale),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        ),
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
          CoinIcon(size: 24 * scale),
          SizedBox(width: 8 * scale),
          Text(s.yourCoins(widget.store.coins),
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
                  maxed
                      ? s.maxed
                      : s.levelLine(level + 1, upgradeMaxLevel, cost),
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
                  child: Text(maxed ? s.doneLabel : s.upgradeBtn,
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
    if (ok) _showStamp();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(ok ? s.upgradeSuccess : s.upgradeNoCoins),
      duration: const Duration(seconds: 1),
    ));
  }

  Widget _tileThemeCard(double scale) {
    final active = widget.store.activeTileColor;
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
          Text(
            '🎨 Màu nền',
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: 17 * scale,
              fontWeight: FontWeight.w800,
              color: GameColors.primary,
            ),
          ),
          SizedBox(height: 4 * scale),
          Text(
            'Đổi tông màu nền toàn tiệm.',
            style: TextStyle(fontSize: 13 * scale, color: GameColors.dim),
          ),
          SizedBox(height: 10 * scale),
          Wrap(
            spacing: 8 * scale,
            runSpacing: 8 * scale,
            children: [
              for (final theme in ShopCosmetics.tileThemes)
                _tileSwatch(theme, active == theme.id, scale),
            ],
          ),
        ],
      ),
    );
  }

  Widget _tileSwatch(TileThemeDef theme, bool isSelected, double scale) {
    final owned = widget.store.isCosmeticOwned(theme.id);
    final canAfford = owned || widget.store.coins >= theme.cost;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: canAfford ? () => _pickTileTheme(theme) : null,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 10 * scale,
            vertical: 7 * scale,
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? theme.swatch.withValues(alpha: 0.16)
                : GameColors.cream,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? GameColors.primary : GameColors.wood,
              width: isSelected ? 2.2 : 1.2,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 14 * scale,
                height: 14 * scale,
                decoration: BoxDecoration(
                  color: theme.swatch,
                  shape: BoxShape.circle,
                  border: Border.all(color: GameColors.woodDark, width: 1),
                ),
              ),
              SizedBox(width: 6 * scale),
              Text(
                owned ? theme.name : '${theme.name} (${theme.cost})',
                style: TextStyle(
                  fontSize: 12.5 * scale,
                  fontWeight: FontWeight.w700,
                  color: canAfford ? GameColors.ink : GameColors.dim,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _decorCard(DecorItemDef item, double scale) {
    final owned = widget.store.isCosmeticOwned(item.id);
    final active = widget.store.activeDecor.contains(item.id);
    final canBuy = owned || widget.store.coins >= item.cost;
    final btnLabel = !owned
        ? '${item.cost} xu'
        : active
            ? 'Đang trưng'
            : 'Trưng bày';
    return Container(
      padding: EdgeInsets.all(12 * scale),
      decoration: BoxDecoration(
        color: GameColors.paper,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: active ? GameColors.primary : GameColors.wood,
          width: active ? 2.2 : 1.8,
        ),
      ),
      child: Row(
        children: [
          Text(item.emoji, style: TextStyle(fontSize: 28 * scale)),
          SizedBox(width: 10 * scale),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 16 * scale,
                    fontWeight: FontWeight.w800,
                    color: GameColors.primary,
                  ),
                ),
                Text(
                  item.desc,
                  style: TextStyle(fontSize: 12.5 * scale, color: GameColors.dim),
                ),
              ],
            ),
          ),
          SizedBox(width: 8 * scale),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: !owned
                  ? (canBuy ? GameColors.brick : Colors.grey)
                  : active
                      ? GameColors.primary
                      : GameColors.woodDark,
              foregroundColor: GameColors.paper,
              minimumSize: Size(92 * scale, 36 * scale),
              padding: EdgeInsets.symmetric(horizontal: 10 * scale),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: canBuy ? () => _toggleDecor(item) : null,
            child: Text(
              btnLabel,
              style: TextStyle(
                fontFamily: 'serif',
                fontSize: 12.5 * scale,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickTileTheme(TileThemeDef theme) async {
    final ok = await widget.store.buyTileTheme(theme.id);
    if (!mounted) return;
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(ok ? 'Đã đổi sang ${theme.name}' : s.upgradeNoCoins),
      duration: const Duration(seconds: 1),
    ));
  }

  Future<void> _toggleDecor(DecorItemDef item) async {
    final wasOwned = widget.store.isCosmeticOwned(item.id);
    final ok = await widget.store.buyOrToggleDecor(item.id);
    if (!mounted) return;
    setState(() {});
    if (ok && !wasOwned) _showStamp();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(
        !ok
            ? s.upgradeNoCoins
            : !wasOwned
                ? 'Đã mua & trưng bày ${item.name}!'
                : widget.store.activeDecor.contains(item.id)
                    ? 'Đã trưng bày ${item.name}'
                    : 'Đã cất ${item.name}',
      ),
      duration: const Duration(seconds: 1),
    ));
  }

  void _showStamp() {
    final overlay = Overlay.of(context);
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => IgnorePointer(
        child: Center(child: UnlockStamp(label: s.upgradeSuccess)),
      ),
    );
    overlay.insert(entry);
    Future.delayed(const Duration(milliseconds: 900), () {
      if (entry.mounted) entry.remove();
    });
  }
}
