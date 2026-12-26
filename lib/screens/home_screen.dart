import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../models/game_mode.dart';
import '../services/data_loader.dart';
import '../services/progress_store.dart';
import '../services/sound_service.dart';
import '../widgets/banners/scene_banner.dart';
import '../widgets/retro/gach_bong_background.dart';
import '../widgets/retro/greeting_dialog.dart';
import '../widgets/retro/retro_button.dart';
import 'about_screen.dart';
import 'achievements_screen.dart';
import 'catalog_screen.dart';
import 'game_screen.dart';
import 'upgrade_screen.dart';

class HomeScreen extends StatefulWidget {
  final GameData data;
  final ProgressStore store;

  const HomeScreen({super.key, required this.data, required this.store});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('[PAGE] init: HomeScreen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GachBongBackground(
        child: SafeArea(
          child: LayoutBuilder(builder: (context, constraints) {
            final scale = uiScaleFor(constraints.biggest);
            return Column(
              children: [
                const SceneBanner(kind: SceneKind.awningStrip),
                _buildTopBar(),
                Expanded(
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(
                          20 * scale, 0, 20 * scale, 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildSignboard(scale),
                          SizedBox(height: 12 * scale),
                          _buildShopfront(scale),
                          SizedBox(height: 12 * scale),
                          _buildStats(scale),
                          SizedBox(height: 16 * scale),
                          _buildActions(scale),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 2, 8, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton(
            tooltip: 'Giới thiệu ứng dụng',
            onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AboutScreen())),
            icon: const Icon(Icons.info_outline),
            color: GameColors.primary,
          ),
          IconButton(
            tooltip: 'Bật/tắt âm thanh và rung',
            onPressed: () async {
              final enabled = !widget.store.soundEnabled;
              await widget.store.setSoundEnabled(enabled);
              await SoundService.applySoundEnabled(enabled);
              setState(() {});
            },
            icon: Icon(widget.store.soundEnabled
                ? Icons.volume_up
                : Icons.volume_off),
            color: GameColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildSignboard(double scale) {
    final signLv = widget.store.upgradeLevel(UpgradeKind.sign);
    // biển hiệu gỗ sơn, treo bằng hai sợi dây
    final rope = Container(
      width: 2.5,
      height: 15 * scale,
      color: GameColors.woodDark,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 15 * scale,
          child: Stack(
            children: [
              Positioned(left: 34 * scale, child: rope),
              Positioned(right: 34 * scale, child: rope),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(
              horizontal: 26 * scale, vertical: 12 * scale),
          decoration: BoxDecoration(
            color: GameColors.woodDark,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: GameColors.wood, width: 3),
            boxShadow: [
              BoxShadow(
                color: GameColors.ink.withValues(alpha: 0.25),
                offset: const Offset(3, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Tiệm Bà Tư',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 40 * scale,
                  fontWeight: FontWeight.w900,
                  color: GameColors.paper,
                  letterSpacing: 1,
                ),
              ),
              Container(
                  height: 2, width: 130 * scale, color: GameColors.cream),
              const SizedBox(height: 4),
              Text(
                'TẠP HÓA · TỪ 1995',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 12 * scale,
                  letterSpacing: 3 * scale,
                  color: GameColors.cream,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (signLv > 0)
                Text('⭐' * signLv,
                    style: TextStyle(fontSize: 13 * scale)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildShopfront(double scale) {
    return Container(
      padding: EdgeInsets.all(5 * scale),
      decoration: BoxDecoration(
        color: GameColors.wood,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: GameColors.woodDark, width: 2.5),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: const SceneBanner(kind: SceneKind.homeShop),
      ),
    );
  }

  Widget _buildActions(double scale) {
    return Column(
      children: [
        RetroButton(
          label: 'Mở cửa',
          scale: scale,
          width: 240,
          fontSize: 24,
          fill: GameColors.brick,
          onTap: () => _openShop(GameMode.shift),
        ),
        SizedBox(height: 14 * scale),
        _caption('Chế độ khác', scale),
        SizedBox(height: 6 * scale),
        Row(
          children: [
            Expanded(
              child: RetroButton(
                label: 'Chơi nhanh 60s',
                scale: scale,
                fontSize: 15,
                fill: GameColors.paper,
                textColor: GameColors.primary,
                onTap: () => _openShop(GameMode.blitz),
              ),
            ),
            SizedBox(width: 8 * scale),
            Expanded(
              child: RetroButton(
                label: 'Vô tận',
                scale: scale,
                fontSize: 15,
                fill: GameColors.paper,
                textColor: GameColors.primary,
                onTap: () => _openShop(GameMode.endless),
              ),
            ),
          ],
        ),
        SizedBox(height: 14 * scale),
        _caption('Góc tiệm', scale),
        SizedBox(height: 6 * scale),
        Row(
          children: [
            _toolTile('📖', 'Sổ hàng', scale, _openCatalog),
            SizedBox(width: 8 * scale),
            _toolTile('🔧', 'Nâng cấp', scale, _openUpgrade),
            SizedBox(width: 8 * scale),
            _toolTile('🏅', 'Thành tích', scale, _openAchievements),
          ],
        ),
      ],
    );
  }

  Widget _caption(String text, double scale) {
    return Row(
      children: [
        Expanded(child: Divider(color: GameColors.wood, thickness: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8 * scale),
          child: Text(
            text.toUpperCase(),
            style: TextStyle(
                fontFamily: 'serif',
                fontSize: 11 * scale,
                letterSpacing: 2,
                fontWeight: FontWeight.w700,
                color: GameColors.dim),
          ),
        ),
        Expanded(child: Divider(color: GameColors.wood, thickness: 1)),
      ],
    );
  }

  Widget _toolTile(
      String emoji, String label, double scale, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 9 * scale),
          decoration: BoxDecoration(
            color: GameColors.paper,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: GameColors.wood, width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(emoji, style: TextStyle(fontSize: 20 * scale)),
              SizedBox(height: 2 * scale),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 12 * scale,
                    fontWeight: FontWeight.w700,
                    color: GameColors.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStats(double scale) {
    return Wrap(
      spacing: 10 * scale,
      runSpacing: 8 * scale,
      alignment: WrapAlignment.center,
      children: [
        _ticket('🪙', 'Xu', '${widget.store.coins}', scale),
        _ticket('🏆', 'Kỷ lục', '${widget.store.highScore}', scale),
        _ticket('📦', 'Đã mở', '${widget.store.unlockedItemCount}/30', scale),
      ],
    );
  }

  Widget _ticket(String emoji, String label, String value, double scale) {
    return Container(
      padding:
          EdgeInsets.symmetric(horizontal: 12 * scale, vertical: 7 * scale),
      decoration: BoxDecoration(
        color: GameColors.paper,
        border: Border.all(color: GameColors.wood, width: 2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: TextStyle(fontSize: 16 * scale)),
          SizedBox(width: 6 * scale),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label.toUpperCase(),
                style: TextStyle(
                  fontSize: 9 * scale,
                  letterSpacing: 1.2,
                  color: GameColors.dim,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 18 * scale,
                  fontWeight: FontWeight.w900,
                  color: GameColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _openShop(GameMode mode) async {
    // TODO: tạm tắt âm thanh mở cửa tiệm
    // if (widget.store.soundEnabled) {
    //   SoundService.play(SoundEffect.open);
    // }
    if (mode == GameMode.shift) {
      await showDialog(context: context, builder: (_) => const GreetingDialog());
      if (!mounted) return;
    }
    await Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => GameScreen(
              data: widget.data,
              store: widget.store,
              tutorial: mode == GameMode.shift && !widget.store.tutorialDone,
              mode: mode,
            )));
    setState(() {});
  }

  void _openCatalog() async {
    await Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => CatalogScreen(data: widget.data, store: widget.store)));
    setState(() {});
  }

  void _openUpgrade() async {
    await Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => UpgradeScreen(store: widget.store)));
    setState(() {});
  }

  void _openAchievements() async {
    await Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => AchievementsScreen(store: widget.store)));
    setState(() {});
  }
}
