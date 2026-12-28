import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../models/game_mode.dart';
import '../services/analytics_service.dart';
import '../services/data_loader.dart';
import '../l10n/strings.dart';
import '../services/progress_store.dart';
import '../services/share_service.dart';
import '../widgets/banners/scene_banner.dart';
import '../widgets/coin_icon.dart';
import '../widgets/retro/gach_bong_background.dart';
import '../widgets/retro/greeting_dialog.dart';
import '../widgets/retro/retro_button.dart';
import '../widgets/anim/rolling_shutter_route.dart';
import '../widgets/anim/page_flip_route.dart';
import 'settings_screen.dart';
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

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _intro;
  bool _introStarted = false;

  @override
  void initState() {
    super.initState();
    _intro = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 650));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_introStarted) return;
    _introStarted = true;
    if (MediaQuery.of(context).disableAnimations) {
      _intro.value = 1;
    } else {
      _intro.forward();
    }
  }

  @override
  void dispose() {
    _intro.dispose();
    super.dispose();
  }

  /// Fade + trượt lên cho từng khối, so le theo thứ tự [index].
  Widget _reveal(int index, Widget child) {
    final start = (index * 0.12).clamp(0.0, 0.7);
    final end = (start + 0.5).clamp(0.0, 1.0);
    final anim = CurvedAnimation(
      parent: _intro,
      curve: Interval(start, end, curve: Curves.easeOut),
    );
    return FadeTransition(
      opacity: anim,
      child: SlideTransition(
        position: Tween(begin: const Offset(0, 0.08), end: Offset.zero)
            .animate(anim),
        child: child,
      ),
    );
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
                          _reveal(0, _buildSignboard(scale)),
                          SizedBox(height: 12 * scale),
                          _reveal(1, _buildShopfront(scale)),
                          SizedBox(height: 12 * scale),
                          _reveal(2, _buildStats(scale)),
                          SizedBox(height: 16 * scale),
                          _reveal(3, _buildActions(scale)),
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
    final done = widget.store.dailyChallengeCompletedToday;
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 4, 8, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Icon nhiệm vụ Thử thách ngày kiểu HUD game
          Tooltip(
            message: 'Thử thách ngày',
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: _showDailyChallengeDialog,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: GameColors.paper,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: done ? GameColors.primary : GameColors.wood,
                        width: 1.8,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          done
                              ? Icons.task_alt_rounded
                              : Icons.assignment_outlined,
                          size: 18,
                          color: done ? GameColors.primary : GameColors.brick,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Nhiệm vụ',
                          style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: done
                                ? GameColors.primary
                                : GameColors.woodDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!done)
                    Positioned(
                      top: -3,
                      right: -3,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: GameColors.brick,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: GameColors.paper,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          IconButton(
            tooltip: s.settings,
            onPressed: () async {
              await Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => SettingsScreen(store: widget.store)));
              if (mounted) setState(() {});
            },
            icon: const Icon(Icons.settings_outlined),
            color: GameColors.primary,
          ),
        ],
      ),
    );
  }

  Future<void> _showDailyChallengeDialog() async {
    final done = widget.store.dailyChallengeCompletedToday;
    final pattern = widget.store.dailyChallengePattern;
    final score = widget.store.dailyChallengeScore;
    final streak = widget.store.dailyChallengeStreak;
    final now = DateTime.now();
    final dateStr =
        '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';

    final action = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: GameColors.paper,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: GameColors.woodDark, width: 2.5),
        ),
        title: Row(
          children: [
            Icon(
              done ? Icons.task_alt_rounded : Icons.assignment_outlined,
              color: done ? GameColors.primary : GameColors.brick,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Thử thách ngày',
                style: const TextStyle(
                  fontFamily: 'serif',
                  fontWeight: FontWeight.w900,
                  color: GameColors.primary,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Ngày $dateStr',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: GameColors.dim,
              ),
            ),
            const SizedBox(height: 12),
            if (done) ...[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: GameColors.cream,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: GameColors.wood, width: 1.5),
                ),
                child: Text(
                  ShareService.patternToEmoji(pattern),
                  style: const TextStyle(fontSize: 24, letterSpacing: 4),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Điểm hôm nay: $score',
                style: const TextStyle(
                  fontFamily: 'serif',
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: GameColors.primary,
                ),
              ),
              if (streak > 0) ...[
                const SizedBox(height: 4),
                Text(
                  'Chuỗi thử thách: $streak ngày',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: GameColors.orange,
                  ),
                ),
              ],
            ] else ...[
              const Text(
                '5 câu cố định giống nhau cho mọi người chơi hôm nay.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: GameColors.ink),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: GameColors.cream,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: GameColors.yellow, width: 1.5),
                ),
                child: const Text(
                  '🎁 Hoàn thành nhận +30 xu',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: GameColors.woodDark,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(s.close),
          ),
          if (done)
            OutlinedButton(
              onPressed: () => Navigator.of(ctx).pop('share'),
              child: const Text('Chia sẻ'),
            ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: GameColors.brick),
            onPressed: () => Navigator.of(ctx).pop('play'),
            child: Text(done ? 'Chơi lại' : 'Chơi ngay'),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (action == 'play') {
      await _openShop(GameMode.daily);
    } else if (action == 'share') {
      final correct = pattern.where((c) => c == 'g' || c == 'y').length;
      await ShareService.shareResult(
        context: context,
        headline: 'Thử thách ngày',
        subtitle: dateStr,
        score: score,
        correct: correct,
        unlockedItems: widget.store.unlockedItemCount,
        totalItems: widget.data.items.length,
        pattern: pattern,
        streakDays: streak,
      );
    }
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
            border: Border.all(
              color: signLv >= 3 ? GameColors.yellow : GameColors.wood,
              width: 3,
            ),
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
                s.shopName,
                textAlign: TextAlign.center,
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
                s.shopTagline,
                textAlign: TextAlign.center,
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
        child: SceneBanner(
          kind: SceneKind.homeShop,
          shelfLevel: widget.store.upgradeLevel(UpgradeKind.shelf),
          signLevel: widget.store.upgradeLevel(UpgradeKind.sign),
          counterLevel: widget.store.upgradeLevel(UpgradeKind.counter),
          activeDecor: widget.store.activeDecor,
        ),
      ),
    );
  }

  Widget _buildActions(double scale) {
    final wrongCount = widget.store.wrongPuzzleCount;
    return Column(
      children: [
        RetroButton(
          label: s.openShop,
          scale: scale,
          fontSize: 22,
          fill: GameColors.brick,
          leading: Icon(
            Icons.storefront_rounded,
            size: 22 * scale,
            color: GameColors.paper,
          ),
          onTap: () => _openShop(GameMode.shift),
        ),
        SizedBox(height: 14 * scale),
        _caption(s.otherModes, scale),
        SizedBox(height: 8 * scale),
        Row(
          children: [
            _modeTile(
              icon: Icons.timer_outlined,
              label: s.modeBlitz,
              scale: scale,
              onTap: () => _openShop(GameMode.blitz),
            ),
            SizedBox(width: 8 * scale),
            _modeTile(
              icon: Icons.all_inclusive_rounded,
              label: s.modeEndless,
              scale: scale,
              onTap: () => _openShop(GameMode.endless),
            ),
          ],
        ),
        if (wrongCount > 0) ...[
          SizedBox(height: 8 * scale),
          _reviewBanner(wrongCount, scale),
        ],
        SizedBox(height: 14 * scale),
        _caption(s.cornerTitle, scale),
        SizedBox(height: 8 * scale),
        Row(
          children: [
            _toolTile('📖', s.catalog, scale, _openCatalog),
            SizedBox(width: 8 * scale),
            _toolTile('🔧', s.upgrade, scale, _openUpgrade),
            SizedBox(width: 8 * scale),
            _toolTile(
              '🏅',
              s.achievements,
              scale,
              _openAchievements,
              badgeCount: widget.store.unclaimedBadgeCount,
            ),
          ],
        ),
      ],
    );
  }

  Widget _modeTile({
    required IconData icon,
    required String label,
    required double scale,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Material(
        color: GameColors.paper,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(
            color: GameColors.wood.withValues(alpha: 0.75),
            width: 1.5,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 10 * scale,
              vertical: 11 * scale,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 18 * scale, color: GameColors.primary),
                SizedBox(width: 6 * scale),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 14 * scale,
                        fontWeight: FontWeight.w700,
                        color: GameColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _reviewBanner(int count, double scale) {
    return Material(
      color: GameColors.redSoft.withValues(alpha: 0.75),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: GameColors.brick.withValues(alpha: 0.45),
          width: 1.5,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => _openShop(GameMode.review),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 14 * scale,
            vertical: 10 * scale,
          ),
          child: Row(
            children: [
              Icon(
                Icons.edit_note_rounded,
                size: 20 * scale,
                color: GameColors.brick,
              ),
              SizedBox(width: 8 * scale),
              Expanded(
                child: Text(
                  s.modeReview,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 14 * scale,
                    fontWeight: FontWeight.w700,
                    color: GameColors.brick,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 8 * scale,
                  vertical: 2 * scale,
                ),
                decoration: BoxDecoration(
                  color: GameColors.brick,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 11 * scale,
                    fontWeight: FontWeight.w800,
                    color: GameColors.paper,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _caption(String text, double scale) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: GameColors.wood.withValues(alpha: 0.5),
            thickness: 1,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8 * scale),
          child: Text(
            text.toUpperCase(),
            style: TextStyle(
                fontFamily: 'serif',
                fontSize: 11 * scale,
                letterSpacing: 1.6,
                fontWeight: FontWeight.w700,
                color: GameColors.dim),
          ),
        ),
        Expanded(
          child: Divider(
            color: GameColors.wood.withValues(alpha: 0.5),
            thickness: 1,
          ),
        ),
      ],
    );
  }

  Widget _toolTile(
    String emoji,
    String label,
    double scale,
    VoidCallback onTap, {
    int badgeCount = 0,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 9 * scale),
              decoration: BoxDecoration(
                color: GameColors.paper,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: GameColors.wood.withValues(alpha: 0.75),
                  width: 1.5,
                ),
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
            if (badgeCount > 0)
              Positioned(
                top: -5,
                right: -4,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: GameColors.brick,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: GameColors.paper, width: 1.5),
                  ),
                  child: Text(
                    '$badgeCount',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: GameColors.paper,
                    ),
                  ),
                ),
              ),
          ],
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
        _ticket(CoinIcon(size: 18 * scale), s.statCoins, '${widget.store.coins}', scale),
        _ticket(Text('🏆', style: TextStyle(fontSize: 16 * scale)), s.statRecord,
            '${widget.store.highScore}', scale),
        _ticket(Text('📦', style: TextStyle(fontSize: 16 * scale)), s.openedOf,
            '${widget.store.unlockedItemCount}/${widget.data.items.length}', scale),
      ],
    );
  }

  Widget _ticket(Widget icon, String label, String value, double scale) {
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
          icon,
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
    // if (widget.store.sfxEnabled) {
    //   SoundService.play(SoundEffect.open);
    // }
    if (mode == GameMode.shift && !widget.store.greetedToday) {
      final proceed = await showDialog<bool>(
        context: context,
        builder: (_) => const GreetingDialog(),
      );
      if (proceed != true || !mounted) return;
      await widget.store.markGreetedToday();
      if (!mounted) return;
    }
    AnalyticsService.logModeSelect(mode: mode);
    await Navigator.of(context).push(RollingShutterRoute<void>(
        builder: (_) => GameScreen(
              data: widget.data,
              store: widget.store,
              tutorial: mode == GameMode.shift && !widget.store.tutorialDone,
              mode: mode,
            )));
    setState(() {});
  }

  void _openCatalog() async {
    await Navigator.of(context).push(PageFlipRoute<void>(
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
