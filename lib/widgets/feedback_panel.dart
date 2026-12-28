import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../game_theme.dart';
import 'banners/scene_banner.dart';
import 'retro/old_lady_painter.dart';

class FeedbackPanel extends StatelessWidget {
  final String title;
  final String reason;
  final String? reaction;
  final String? pointsLabel;
  final String buttonLabel;
  final VoidCallback onNext;
  final double scale;
  final SceneKind? bannerKind;
  final bool? reactionCorrect;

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
    this.reactionCorrect,
  });

  @override
  Widget build(BuildContext context) {
    final scale = this.scale;
    final avatarSize = 58 * scale;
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
                if (reactionCorrect != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: _BatauReaction(
                      correct: reactionCorrect!,
                      size: avatarSize,
                    ),
                  ),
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

/// Avatar Bà Tư gật đầu (đúng) / lắc đầu nhẹ (sai) khi có kết quả.
class _BatauReaction extends StatelessWidget {
  final bool correct;
  final double size;

  const _BatauReaction({required this.correct, required this.size});

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    Widget avatar = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: GameColors.cream,
        border: Border.all(color: GameColors.woodDark, width: 2),
      ),
      child: ClipOval(
        child: CustomPaint(
          painter: const OldLadyPainter(),
          size: Size(size, size),
        ),
      ),
    );
    if (reduceMotion) return avatar;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 620),
      builder: (context, t, child) {
        final angle = correct
            ? -0.14 * math.sin(t * math.pi * 2)
            : 0.12 * math.sin(t * math.pi * 5) * (1 - t);
        return Transform.rotate(
          angle: angle,
          alignment: Alignment.bottomCenter,
          child: child,
        );
      },
      child: avatar,
    );
  }
}
