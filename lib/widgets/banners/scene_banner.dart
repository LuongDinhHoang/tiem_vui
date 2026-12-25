import 'package:flutter/material.dart';

import 'scene_painters.dart';

enum SceneKind { shopfront, homeShop, closing, shelf, welcome, awningStrip, correct, wrong }

class SceneBanner extends StatelessWidget {
  final SceneKind kind;

  const SceneBanner({super.key, required this.kind});

  @override
  Widget build(BuildContext context) {
    final painter = switch (kind) {
      SceneKind.shopfront => const ShopfrontPainter(),
      SceneKind.homeShop => const HomeShopPainter(),
      SceneKind.closing => const ClosingScenePainter(),
      SceneKind.shelf => const ShelfScenePainter(),
      SceneKind.welcome => const WelcomeScenePainter(),
      SceneKind.awningStrip => const AwningStripPainter(),
      SceneKind.correct => const CorrectScenePainter(),
      SceneKind.wrong => const WrongScenePainter(),
    };
    final aspect =
        kind == SceneKind.awningStrip ? 320 / 28.0 : 320 / 120.0;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: AspectRatio(
          aspectRatio: aspect,
          child: CustomPaint(painter: painter),
        ),
      ),
    );
  }
}
