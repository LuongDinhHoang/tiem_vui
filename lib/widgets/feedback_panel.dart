import 'package:flutter/material.dart';

import '../game_theme.dart';
import 'banners/scene_banner.dart';

class FeedbackPanel extends StatelessWidget {
  final String title;
  final String reason;
  final String? reaction;
  final String? pointsLabel;
  final String buttonLabel;
  final VoidCallback onNext;
  final double scale;
  final SceneKind? bannerKind;

  const FeedbackPanel({
    super.key,
    required this.title,
    required this.reason,
    this.reaction,
    this.pointsLabel,
    required this.buttonLabel,
    required this.onNext,
    this.scale = 1,
    this.bannerKind,
  });

  @override
  Widget build(BuildContext context) {
    final scale = this.scale;
    return Dialog(
      backgroundColor: GameColors.paper,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: GameColors.woodDark, width: 3),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Padding(
          padding: EdgeInsets.all(20 * scale),
          child: Semantics(
            liveRegion: true,
            container: true,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (bannerKind != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: SceneBanner(kind: bannerKind!),
                  ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 20 * scale,
                            fontWeight: FontWeight.w800),
                      ),
                    ),
                    if (pointsLabel != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: GameColors.yellow,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          pointsLabel!,
                          style: TextStyle(
                              fontSize: 14 * scale,
                              fontWeight: FontWeight.w800),
                        ),
                      ),
                  ],
                ),
                if (reaction != null && reaction!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      reaction!,
                      style: TextStyle(
                          fontSize: 14 * scale,
                          fontWeight: FontWeight.w600,
                          color: GameColors.dim),
                    ),
                  ),
                ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: 110 * scale),
                  child: SingleChildScrollView(
                    child: Text(
                      reason,
                      style: TextStyle(fontSize: 15 * scale, height: 1.35),
                    ),
                  ),
                ),
                SizedBox(height: 14 * scale),
                SizedBox(
                  width: double.infinity,
                  height: 46 * scale,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: GameColors.primary,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                    ),
                    onPressed: onNext,
                    child: Text(
                      buttonLabel,
                      style: TextStyle(
                          fontSize: 17 * scale, fontWeight: FontWeight.w700),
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
}
