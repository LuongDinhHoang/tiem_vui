import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../l10n/app_language.dart';
import '../l10n/strings.dart';
import '../services/notification_service.dart';
import '../services/progress_store.dart';
import '../services/sound_service.dart';
import '../widgets/retro/gach_bong_background.dart';
import 'about_screen.dart';
import 'privacy_policy_screen.dart';

class SettingsScreen extends StatefulWidget {
  final ProgressStore store;

  const SettingsScreen({super.key, required this.store});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  ProgressStore get store => widget.store;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: GameColors.paper,
        foregroundColor: GameColors.primary,
        elevation: 0,
        centerTitle: true,
        title: Text(s.settings,
            style: const TextStyle(
                fontFamily: 'serif', fontSize: 21, fontWeight: FontWeight.w800)),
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
              _sectionTitle(s.languageLabel, scale),
              _card(scale, children: [_languageTile(scale)]),
              SizedBox(height: 14 * scale),
              _sectionTitle(s.audioSection, scale),
              _card(scale, children: [
                _switchTile(s.musicLabel, s.musicSubtitle, store.musicEnabled,
                    (v) async {
                  await store.setMusicEnabled(v);
                  await SoundService.applySoundEnabled(v);
                  if (mounted) setState(() {});
                }),
                _switchTile(s.sfxLabel, s.sfxSubtitle, store.sfxEnabled,
                    (v) async {
                  await store.setSfxEnabled(v);
                  await SoundService.applySoundEnabled(v);
                  if (mounted) setState(() {});
                }),
                _switchTile(s.hapticLabel, s.hapticSubtitle, store.hapticEnabled,
                    (v) async {
                  await store.setHapticEnabled(v);
                  if (mounted) setState(() {});
                }),
              ]),
              SizedBox(height: 14 * scale),
              _sectionTitle('Nhắc mở quán', scale),
              _card(scale, children: [
                _switchTile(
                  'Thông báo hàng ngày',
                  'Nhắc nhẹ lúc 12:30 trưa và 19:30 tối để giữ streak',
                  store.reminderEnabled,
                  (v) async {
                    await store.setReminderEnabled(v);
                    await NotificationService.syncReminders(
                      enabled: v,
                      streakDays: store.streakDays,
                      requestIfNeeded: v,
                    );
                    if (mounted) setState(() {});
                  },
                ),
              ]),
              SizedBox(height: 14 * scale),
              _sectionTitle(s.infoSection, scale),
              _card(scale, children: [
                _actionTile(s.about, Icons.info_outline, scale,
                    () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const AboutScreen()))),
                _actionTile(s.privacyPolicy, Icons.privacy_tip_outlined, scale,
                    () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const PrivacyPolicyScreen()))),
                _actionTile(s.licenseLink, Icons.description_outlined, scale,
                    () => showLicensePage(
                        context: context,
                        applicationName: s.appTitle,
                        applicationVersion: '1.0.0')),
              ]),
              SizedBox(height: 14 * scale),
              _sectionTitle(s.dataSection, scale),
              _card(scale, children: [
                _actionTile(s.resetProgress, Icons.restart_alt_outlined, scale,
                    _confirmReset,
                    danger: true),
              ]),
              SizedBox(height: 18 * scale),
              Center(
                child: Text(s.versionFooter,
                    style: TextStyle(
                        fontSize: 13 * scale,
                        color: GameColors.dim,
                        fontStyle: FontStyle.italic)),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _languageTile(double scale) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12 * scale, vertical: 8 * scale),
      child: Row(
        children: [
          Icon(Icons.language, color: GameColors.primary),
          SizedBox(width: 12 * scale),
          Expanded(
            child: SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'vi', label: Text(s.languageVietnamese)),
                ButtonSegment(value: 'en', label: Text(s.languageEnglish)),
              ],
              selected: {appLanguage.value},
              showSelectedIcon: false,
              onSelectionChanged: (set) => _setLanguage(set.first),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _setLanguage(String code) async {
    await store.setLanguage(code);
    appLanguage.value = code;
    s = code == 'en' ? const StringsEn() : const StringsVi();
    if (mounted) setState(() {});
  }

  Widget _sectionTitle(String text, double scale) => Padding(
        padding: EdgeInsets.only(left: 4 * scale, bottom: 6 * scale),
        child: Text(text,
            style: TextStyle(
                fontFamily: 'serif',
                fontSize: 17 * scale,
                fontWeight: FontWeight.w800,
                color: GameColors.primary)),
      );

  Widget _card(double scale, {required List<Widget> children}) => Material(
        color: GameColors.paper,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: GameColors.wood, width: 2),
        ),
        child: Column(children: children),
      );

  Widget _switchTile(
      String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile.adaptive(
      title: Text(title,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 13)),
      value: value,
      activeTrackColor: GameColors.primary,
      onChanged: onChanged,
    );
  }

  Widget _actionTile(String title, IconData icon, double scale, VoidCallback onTap,
      {bool danger = false}) {
    final color = danger ? GameColors.brick : GameColors.primary;
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title,
          style: TextStyle(
              fontWeight: FontWeight.w700, fontSize: 15 * scale, color: color)),
      trailing: Icon(Icons.chevron_right, color: GameColors.dim),
      onTap: onTap,
    );
  }

  Future<void> _confirmReset() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.resetConfirmTitle),
        content: Text(s.resetConfirmBody),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(s.cancel)),
          FilledButton(
              style: FilledButton.styleFrom(backgroundColor: GameColors.brick),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(s.resetAction)),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await store.resetProgress();
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).popUntil((route) => route.isFirst);
    messenger.showSnackBar(SnackBar(
        content: Text(s.resetDone), duration: const Duration(seconds: 2)));
  }
}
