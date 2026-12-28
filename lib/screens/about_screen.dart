import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../widgets/retro/gach_bong_background.dart';
import '../l10n/strings.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {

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
                        s.home,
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
        s.aboutTitle,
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
          _section(s.shopName, s.aboutShopSub, scale,
              big: true),
          SizedBox(height: 10 * scale),
          _body(
            s.aboutIntro,
            scale,
          ),
          SizedBox(height: 14 * scale),
          _section(s.aboutHowTo, '', scale),
          SizedBox(height: 6 * scale),
          _bullet(s.aboutB1, scale),
          _bullet(s.aboutB2, scale),
          _bullet(s.aboutB3, scale),
          _bullet(s.aboutB4, scale),
          _bullet(s.aboutB5, scale),
          _bullet(s.aboutB6, scale),
          _bullet(s.aboutB7, scale),
          _bullet(s.aboutB8, scale),
          SizedBox(height: 14 * scale),
          _section(s.aboutInShop, '', scale),
          SizedBox(height: 6 * scale),
          _bullet(s.aboutS1, scale),
          _bullet(s.aboutS2, scale),
          _bullet(s.aboutS3, scale),
          SizedBox(height: 14 * scale),
          _section(s.aboutSources, '', scale),
          SizedBox(height: 6 * scale),
          _bullet(s.aboutR1, scale),
          _bullet(s.aboutR2, scale),
          SizedBox(height: 16 * scale),
          Divider(color: GameColors.wood),
          SizedBox(height: 8 * scale),
          _body(s.aboutVersion, scale,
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
