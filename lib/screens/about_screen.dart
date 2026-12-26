import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../widgets/retro/gach_bong_background.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('[PAGE] init: AboutScreen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GachBongBackground(
        child: SafeArea(
          child: LayoutBuilder(builder: (context, constraints) {
            final scale = uiScaleFor(constraints.biggest);
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20 * scale, vertical: 16),
              child: Column(
                children: [
                  _signboard(scale),
                  SizedBox(height: 16 * scale),
                  _paperCard(scale),
                  SizedBox(height: 20 * scale),
                  SizedBox(
                    width: 220 * scale,
                    height: 50 * scale,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: GameColors.brick,
                        foregroundColor: GameColors.paper,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(
                        'Về nhà',
                        style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 18 * scale,
                            fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _signboard(double scale) {
    return Container(
      padding:
          EdgeInsets.symmetric(horizontal: 22 * scale, vertical: 10 * scale),
      decoration: BoxDecoration(
        color: GameColors.paper,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: GameColors.woodDark, width: 3),
        boxShadow: [
          BoxShadow(
            color: GameColors.ink.withValues(alpha: 0.25),
            offset: const Offset(3, 4),
          ),
        ],
      ),
      child: Text(
        'Giới thiệu',
        style: TextStyle(
          fontFamily: 'serif',
          fontSize: 34 * scale,
          fontWeight: FontWeight.w900,
          color: GameColors.brick,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _paperCard(double scale) {
    return Container(
      padding: EdgeInsets.all(16 * scale),
      decoration: BoxDecoration(
        color: GameColors.paper,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: GameColors.wood, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _section('Tiệm Bà Tư', 'Trò chơi rèn cách chọn đồ đúng nhu cầu', scale,
              big: true),
          SizedBox(height: 10 * scale),
          _body(
            'Bạn là chủ một tiệm tạp hóa nhỏ. Mỗi khách ghé qua kể một câu '
            'chuyện và cần đúng một món đồ phù hợp. Nghe kỹ, chọn đúng trên '
            'kệ — càng nhanh, điểm càng cao!',
            scale,
          ),
          SizedBox(height: 14 * scale),
          _section('Cách chơi', '', scale),
          SizedBox(height: 6 * scale),
          _bullet('Đọc lời kể của khách.', scale),
          _bullet('Chọn món phù hợp trên kệ trong 30 giây.', scale),
          _bullet('Đúng và nhanh → nhiều điểm, mở thêm món mới.', scale),
          SizedBox(height: 14 * scale),
          _section('Trong tiệm có', '', scale),
          SizedBox(height: 6 * scale),
          _bullet('30 món đồ tạp hóa quen thuộc.', scale),
          _bullet('300 câu đố chia 4 cấp mở khóa.', scale),
          _bullet('Chơi hoàn toàn ngoại tuyến.', scale),
          SizedBox(height: 16 * scale),
          Divider(color: GameColors.wood),
          SizedBox(height: 8 * scale),
          _body('Phiên bản 1.0 · Gợi nhớ tuổi thơ 9x – 2000', scale,
              italic: true),
        ],
      ),
    );
  }

  Widget _section(String title, String subtitle, double scale,
      {bool big = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: 'serif',
            fontSize: (big ? 24 : 18) * scale,
            fontWeight: FontWeight.w800,
            color: GameColors.primary,
          ),
        ),
        if (subtitle.isNotEmpty)
          Text(
            subtitle,
            style: TextStyle(
                fontSize: 13 * scale, color: GameColors.dim),
          ),
      ],
    );
  }

  Widget _body(String text, double scale, {bool italic = false}) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 15 * scale,
        height: 1.4,
        color: GameColors.ink,
        fontStyle: italic ? FontStyle.italic : FontStyle.normal,
      ),
    );
  }

  Widget _bullet(String text, double scale) {
    return Padding(
      padding: EdgeInsets.only(bottom: 3 * scale),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ',
              style: TextStyle(
                  fontSize: 15 * scale,
                  color: GameColors.brick,
                  fontWeight: FontWeight.w800)),
          Expanded(child: _body(text, scale)),
        ],
      ),
    );
  }
}
