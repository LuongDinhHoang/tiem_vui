import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../game_theme.dart';
import '../l10n/app_language.dart';

class ShareService {
  static const androidStoreUrl =
      'https://play.google.com/store/apps/details?id=vn.tiembatu.app';
  static const downloadHint = 'play.google.com · vn.tiembatu.app';

  /// Chuyển pattern kết quả (`'g'`, `'y'`, `'r'`) sang chuỗi ô emoji kiểu Wordle.
  static String patternToEmoji(List<String> pattern) => pattern
      .map((c) => switch (c) {
            'g' => '🟩',
            'y' => '🟨',
            _ => '🟥',
          })
      .join();

  /// Chia sẻ kết quả dạng ảnh Share Card phong cách retro Tiệm Bà Tư + text Wordle.
  /// Nếu tạo ảnh thất bại trên môi trường đặc biệt, tự fallback sang chia sẻ text.
  static Future<void> shareResult({
    required BuildContext context,
    required String headline,
    required int score,
    required int correct,
    required int unlockedItems,
    required int totalItems,
    bool showScore = true,
    List<String> pattern = const [],
    String? subtitle,
    int streakDays = 0,
  }) async {
    final isEn = appLanguage.value == 'en';
    final buffer = StringBuffer()
      ..writeln(isEn ? "🏪 Auntie Tu's Shop" : '🏪 Tiệm Bà Tư')
      ..writeln(subtitle != null ? '$headline · $subtitle' : headline);
    if (pattern.isNotEmpty) {
      buffer.writeln(patternToEmoji(pattern));
    }
    if (showScore) {
      buffer.writeln(isEn ? 'Score: $score' : 'Điểm: $score');
    }
    buffer.writeln(isEn ? 'Correct: $correct' : 'Trả lời đúng: $correct câu');
    if (streakDays > 0) {
      buffer.writeln(
          isEn ? 'Streak: $streakDays days' : 'Chuỗi: $streakDays ngày');
    }
    buffer
      ..writeln(isEn
          ? 'Unlocked: $unlockedItems/$totalItems items'
          : 'Đã mở: $unlockedItems/$totalItems món')
      ..write(isEn ? 'Play: $androidStoreUrl' : 'Chơi thử: $androidStoreUrl');
    final shareText = buffer.toString();

    final box = context.findRenderObject() as RenderBox?;
    final origin = box != null && box.hasSize
        ? box.localToGlobal(Offset.zero) & box.size
        : null;

    try {
      final pngBytes = await renderShareCardPng(
        headline: headline,
        subtitle: subtitle,
        score: score,
        correct: correct,
        unlockedItems: unlockedItems,
        totalItems: totalItems,
        showScore: showScore,
        pattern: pattern,
        streakDays: streakDays,
      );
      if (pngBytes != null) {
        final file = File(
            '${Directory.systemTemp.path}/tiem_ba_tu_share_${DateTime.now().millisecondsSinceEpoch}.png');
        await file.writeAsBytes(pngBytes, flush: true);
        await Share.shareXFiles(
          [XFile(file.path, mimeType: 'image/png')],
          text: shareText,
          subject: isEn ? "Auntie Tu's Shop" : 'Tiệm Bà Tư',
          sharePositionOrigin: origin,
        );
        return;
      }
    } catch (e) {
      debugPrint('[SHARE] image share failed, fallback text: $e');
    }

    await Share.share(
      shareText,
      subject: isEn ? "Auntie Tu's Shop" : 'Tiệm Bà Tư',
      sharePositionOrigin: origin,
    );
  }

  /// Render ảnh share card retro 720×900 PNG bằng Canvas (không cần RepaintBoundary).
  static Future<List<int>?> renderShareCardPng({
    required String headline,
    String? subtitle,
    required int score,
    required int correct,
    required int unlockedItems,
    required int totalItems,
    bool showScore = true,
    List<String> pattern = const [],
    int streakDays = 0,
  }) async {
    const w = 720.0;
    const h = 900.0;
    final isEn = appLanguage.value == 'en';
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder, const Rect.fromLTWH(0, 0, w, h));

    // Nền kem + họa tiết gạch bông nhẹ.
    canvas.drawRect(
      const Rect.fromLTWH(0, 0, w, h),
      Paint()..color = GameColors.cream,
    );
    final tileLine = Paint()
      ..color = GameColors.woodDark.withValues(alpha: 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    const tile = 72.0;
    for (var y = 0.0; y < h; y += tile) {
      for (var x = 0.0; x < w; x += tile) {
        final c = Offset(x + tile / 2, y + tile / 2);
        const r = tile * 0.25;
        canvas.drawPath(
          Path()
            ..moveTo(c.dx, c.dy - r)
            ..lineTo(c.dx + r, c.dy)
            ..lineTo(c.dx, c.dy + r)
            ..lineTo(c.dx - r, c.dy)
            ..close(),
          tileLine,
        );
      }
    }

    // Khung giấy ố trung tâm.
    final cardRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(44, 44, w - 88, h - 88),
      const Radius.circular(24),
    );
    canvas.drawRRect(
      cardRect.shift(const Offset(0, 8)),
      Paint()..color = GameColors.ink.withValues(alpha: 0.16),
    );
    canvas.drawRRect(cardRect, Paint()..color = GameColors.paper);
    canvas.drawRRect(
      cardRect,
      Paint()
        ..color = GameColors.woodDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6,
    );

    // Dải mái hiên sọc xanh rêu - kem phía trên thẻ.
    final stripeW = (w - 88) / 8;
    canvas.save();
    canvas.clipRRect(cardRect);
    for (var i = 0; i < 8; i++) {
      final color = i.isEven ? GameColors.primary : GameColors.paper;
      canvas.drawRect(
        Rect.fromLTWH(44 + i * stripeW, 44, stripeW, 46),
        Paint()..color = color,
      );
    }
    canvas.restore();
    canvas.drawLine(
      const Offset(44, 90),
      const Offset(w - 44, 90),
      Paint()
        ..color = GameColors.woodDark
        ..strokeWidth = 4,
    );

    // Biển hiệu gỗ Tiệm Bà Tư.
    final signRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(130, 128, w - 260, 122),
      const Radius.circular(14),
    );
    canvas.drawRRect(signRect, Paint()..color = GameColors.woodDark);
    canvas.drawRRect(
      signRect,
      Paint()
        ..color = GameColors.wood
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5,
    );
    _drawCenteredText(
      canvas,
      isEn ? "Auntie Tu's Shop" : 'Tiệm Bà Tư',
      y: 148,
      width: w,
      style: const TextStyle(
        fontFamily: 'serif',
        fontSize: 48,
        fontWeight: FontWeight.w900,
        color: GameColors.paper,
      ),
    );
    _drawCenteredText(
      canvas,
      isEn ? 'GENERAL STORE · EST. 1995' : 'TẠP HÓA · TỪ 1995',
      y: 210,
      width: w,
      style: const TextStyle(
        fontFamily: 'serif',
        fontSize: 18,
        fontWeight: FontWeight.w700,
        letterSpacing: 4,
        color: GameColors.cream,
      ),
    );

    // Tiêu đề & phụ đề (ngày).
    _drawCenteredText(
      canvas,
      headline,
      y: 292,
      width: w,
      style: const TextStyle(
        fontFamily: 'serif',
        fontSize: 38,
        fontWeight: FontWeight.w900,
        color: GameColors.brick,
      ),
    );
    if (subtitle != null) {
      _drawCenteredText(
        canvas,
        subtitle,
        y: 344,
        width: w,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: GameColors.dim,
        ),
      );
    }

    // Lưới ô màu kiểu Wordle (nếu có pattern).
    var nextY = subtitle != null ? 404.0 : 374.0;
    if (pattern.isNotEmpty) {
      const boxSize = 78.0;
      const gap = 16.0;
      final totalW =
          pattern.length * boxSize + (pattern.length - 1) * gap;
      final startX = (w - totalW) / 2;
      for (var i = 0; i < pattern.length; i++) {
        final color = switch (pattern[i]) {
          'g' => const Color(0xFF4F8A4B),
          'y' => const Color(0xFFD99A2B),
          _ => const Color(0xFFB23A2A),
        };
        final rect = RRect.fromRectAndRadius(
          Rect.fromLTWH(startX + i * (boxSize + gap), nextY, boxSize, boxSize),
          const Radius.circular(14),
        );
        canvas.drawRRect(rect, Paint()..color = color);
        canvas.drawRRect(
          rect,
          Paint()
            ..color = GameColors.woodDark.withValues(alpha: 0.4)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3,
        );
      }
      nextY += boxSize + 44;
    }

    // Khối điểm số chính.
    if (showScore) {
      _drawCenteredText(
        canvas,
        isEn ? '$score pts' : '$score điểm',
        y: nextY,
        width: w,
        style: const TextStyle(
          fontFamily: 'serif',
          fontSize: 64,
          fontWeight: FontWeight.w900,
          color: GameColors.primary,
        ),
      );
      nextY += 86;
    }

    // Hàng thống kê gọn.
    final stats = <String>[
      isEn ? '$correct correct' : 'Đúng $correct câu',
      if (streakDays > 0)
        isEn ? '$streakDays-day streak' : 'Chuỗi $streakDays ngày',
      isEn
          ? '$unlockedItems/$totalItems items'
          : 'Mở $unlockedItems/$totalItems món',
    ];
    final boxRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(92, nextY + 8, w - 184, 78),
      const Radius.circular(14),
    );
    canvas.drawRRect(boxRect, Paint()..color = GameColors.cream);
    canvas.drawRRect(
      boxRect,
      Paint()
        ..color = GameColors.wood
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
    _drawCenteredText(
      canvas,
      stats.join('   ·   '),
      y: nextY + 32,
      width: w,
      style: const TextStyle(
        fontSize: 23,
        fontWeight: FontWeight.w800,
        color: GameColors.ink,
      ),
    );

    // Footer kêu gọi & link tải.
    canvas.drawLine(
      const Offset(140, 746),
      const Offset(w - 140, 746),
      Paint()
        ..color = GameColors.wood.withValues(alpha: 0.5)
        ..strokeWidth = 2,
    );
    _drawCenteredText(
      canvas,
      isEn ? 'Open the shop with Auntie Tu!' : 'Mở tiệm cùng bà Tư nhé!',
      y: 768,
      width: w,
      style: const TextStyle(
        fontFamily: 'serif',
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: GameColors.primary,
      ),
    );
    _drawCenteredText(
      canvas,
      downloadHint,
      y: 806,
      width: w,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        letterSpacing: 1,
        color: GameColors.dim,
      ),
    );

    final picture = recorder.endRecording();
    final image = await picture.toImage(w.toInt(), h.toInt());
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    return data?.buffer.asUint8List();
  }

  static void _drawCenteredText(
    Canvas canvas,
    String text, {
    required double y,
    required double width,
    required TextStyle style,
  }) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout(maxWidth: width - 96);
    painter.paint(canvas, Offset((width - painter.width) / 2, y));
  }
}
