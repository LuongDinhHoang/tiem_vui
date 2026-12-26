import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../models/item.dart';
import '../services/data_loader.dart';
import '../services/progress_store.dart';
import '../widgets/banners/scene_banner.dart';
import '../widgets/item_icon.dart';
import '../widgets/retro/gach_bong_background.dart';

class CatalogScreen extends StatefulWidget {
  final GameData data;
  final ProgressStore store;

  const CatalogScreen({super.key, required this.data, required this.store});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('[PAGE] init: CatalogScreen');
  }

  @override
  Widget build(BuildContext context) {
    final unlocked = widget.store.unlockedTier;
    return Scaffold(
      appBar: _buildAppBar(),
      body: GachBongBackground(
        child: LayoutBuilder(builder: (context, constraints) {
          final scale = uiScaleFor(constraints.biggest);
          final cols = constraints.maxWidth >= 560 ? 3 : 2;
          return ListView(
            padding: EdgeInsets.all(14 * scale),
            children: [
              const SceneBanner(kind: SceneKind.shelf),
              SizedBox(height: 12 * scale),
              Text(
                'Đã mở ${widget.store.unlockedItemCount}/30 món',
                style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 18 * scale,
                    fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 4 * scale),
              Text(
                _milestoneText(),
                style: TextStyle(color: GameColors.dim, fontSize: 15 * scale),
              ),
              SizedBox(height: 12 * scale),
              GridView.count(
                crossAxisCount: cols,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: cols == 3 ? 1.3 : 1.2,
                children: [
                  for (final item in widget.data.items)
                    _card(context, item, unlocked, scale),
                ],
              ),
            ],
          );
        }),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: GameColors.paper,
      foregroundColor: GameColors.primary,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      title: const Text(
        'Sổ hàng',
        style: TextStyle(
            fontFamily: 'serif',
            fontSize: 22,
            fontWeight: FontWeight.w800,
            letterSpacing: 1),
      ),
      shape: const Border(
        bottom: BorderSide(color: GameColors.woodDark, width: 3),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(5),
        child: Container(height: 5, color: GameColors.wood),
      ),
    );
  }

  String _milestoneText() {
    final correct = widget.store.totalCorrect;
    if (correct >= 30) return 'Kho đã mở hết — quá giỏi!';
    final next = correct >= 15 ? 30 : correct >= 5 ? 15 : 5;
    return 'Còn ${next - correct} lượt đúng nữa để mở 6 món mới';
  }

  Widget _card(BuildContext context, Item item, int unlockedTier, double scale) {
    final locked = item.tier > unlockedTier;
    return Container(
      padding: EdgeInsets.all(8 * scale),
      decoration: BoxDecoration(
        color: locked ? GameColors.paper : GameColors.pastelFor(item.id),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: GameColors.wood, width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (locked)
            Text('🔒', style: TextStyle(fontSize: 30 * scale))
          else
            ItemIcon(item: item, size: 34 * scale),
          SizedBox(height: 6 * scale),
          Text(
            locked ? 'Mở ở ${item.unlockAt} lượt đúng' : item.name,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 16 * scale,
              fontWeight: FontWeight.w700,
              color: locked ? GameColors.dim : GameColors.ink,
            ),
          ),
          if (!locked)
            Padding(
              padding: EdgeInsets.only(top: 3 * scale),
              child: Text(
                item.shortTrait,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontSize: 13 * scale, color: GameColors.dim),
              ),
            ),
        ],
      ),
    );
  }
}
