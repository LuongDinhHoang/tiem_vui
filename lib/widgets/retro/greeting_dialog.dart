import 'package:flutter/material.dart';

import '../../game_theme.dart';
import 'old_lady_painter.dart';
import '../../l10n/strings.dart';

/// Bà Tư chào khách trước khi vào tiệm.
class GreetingDialog extends StatelessWidget {
  const GreetingDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: GameColors.paper,
      insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: GameColors.woodDark, width: 3),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: AspectRatio(
                aspectRatio: 320 / 240,
                child: CustomPaint(painter: const OldLadyPainter()),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              s.greetingRole,
              style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: GameColors.dim),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: GameColors.cream,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: GameColors.wood, width: 2),
              ),
              child: Text(
                s.greetingLine,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: GameColors.ink,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: GameColors.brick,
                  foregroundColor: GameColors.paper,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () => Navigator.of(context).pop(true),
                child: Text(
                  s.greetingOk,
                  style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 18,
                      fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
