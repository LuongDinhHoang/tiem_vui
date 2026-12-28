import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../models/item.dart';
import '../services/data_loader.dart';
import '../services/progress_store.dart';
import '../widgets/banners/scene_banner.dart';
import '../widgets/item_icon.dart';
import '../widgets/item_image_dialog.dart';
import '../widgets/retro/gach_bong_background.dart';
import '../l10n/strings.dart';

class CatalogScreen extends StatefulWidget {
  final GameData data;
  final ProgressStore store;

  const CatalogScreen({super.key, required this.data, required this.store});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {

  @override
  Widget build(BuildContext context) {
    final unlocked = widget.store.unlockedTier;
    final unlockedCount = widget.store.unlockedItemCount;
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
                s.unlockedCount(unlockedCount, widget.data.items.length),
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
      title: Text(
        s.catalogTitle,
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
    const thresholds = ProgressStore.tierThresholds;
    const perTier = [0, 6, 6, 6, 10];
    if (correct >= thresholds.last) return s.allOpened;
    final nextIdx = thresholds.indexWhere((t) => t > correct);
    final next = thresholds[nextIdx];
    return s.moreToOpen(next - correct, perTier[nextIdx]);
  }

  void _showItemImageDialog(Item item) {
    showDialog<void>(
      context: context,
      builder: (_) => ItemImageDialog(item: item, showTraits: true),
    );
  }

  Widget _card(BuildContext context, Item item, int unlockedTier, double scale) {
    final locked = item.tier > unlockedTier;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: locked ? GameColors.paper : GameColors.pastelFor(item.id),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: GameColors.wood, width: 2),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: locked ? null : () => _showItemImageDialog(item),
                child: Padding(
                  padding: EdgeInsets.all(8 * scale),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (locked)
                        Text('🔒', style: TextStyle(fontSize: 30 * scale))
                      else
                        ItemIcon(item: item, size: 34 * scale),
                      SizedBox(height: 6 * scale),
                      Text(
                        locked ? s.openAt(item.unlockAt) : item.name,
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
                ),
              ),
            ),
          ),
          if (!locked)
            Positioned(
              top: 4,
              right: 4,
              child: Semantics(
                button: true,
                label: s.viewPhoto(item.name),
                child: Material(
                  color: GameColors.paper.withValues(alpha: 0.88),
                  shape: const CircleBorder(
                    side: BorderSide(color: GameColors.wood, width: 1),
                  ),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => _showItemImageDialog(item),
                    child: const Padding(
                      padding: EdgeInsets.all(4),
                      child: Icon(
                        Icons.info_outline,
                        size: 18,
                        color: GameColors.woodDark,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
