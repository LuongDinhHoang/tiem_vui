import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../services/progress_store.dart';
import '../services/sound_service.dart';
import '../l10n/strings.dart';

class AudioSettingsDialog extends StatefulWidget {
  final ProgressStore store;

  const AudioSettingsDialog({super.key, required this.store});

  @override
  State<AudioSettingsDialog> createState() => _AudioSettingsDialogState();
}

class _AudioSettingsDialogState extends State<AudioSettingsDialog> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: GameColors.paper,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: GameColors.woodDark, width: 2.5),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 340),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      s.audioSection,
                      style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: GameColors.primary,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: s.close,
                    visualDensity: VisualDensity.compact,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, color: GameColors.woodDark),
                  ),
                ],
              ),
              const Divider(color: GameColors.wood),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                activeTrackColor: GameColors.primary,
                title: Text(
                  s.musicLabel,
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(s.musicSubtitle),
                value: widget.store.musicEnabled,
                onChanged: (v) async {
                  await widget.store.setMusicEnabled(v);
                  await SoundService.applySoundEnabled(v);
                  if (mounted) setState(() {});
                },
              ),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                activeTrackColor: GameColors.primary,
                title: Text(
                  s.sfxLabel,
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(s.sfxSubtitle),
                value: widget.store.sfxEnabled,
                onChanged: (v) async {
                  await widget.store.setSfxEnabled(v);
                  if (mounted) setState(() {});
                },
              ),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                activeTrackColor: GameColors.primary,
                title: Text(
                  s.hapticLabel,
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(s.hapticSubtitle),
                value: widget.store.hapticEnabled,
                onChanged: (v) async {
                  await widget.store.setHapticEnabled(v);
                  if (mounted) setState(() {});
                },
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: GameColors.brick,
                    foregroundColor: GameColors.paper,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text(
                    'Xong',
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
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
