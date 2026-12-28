import 'package:flutter/material.dart';

import '../game_theme.dart';
import 'retro/customer_portrait.dart';

class SpeechBubble extends StatelessWidget {
  final String customerName;
  final String customerEmoji;
  final String dialogue;
  final String note;
  final double scale;
  final bool isVip;

  const SpeechBubble({
    super.key,
    required this.customerName,
    required this.customerEmoji,
    required this.dialogue,
    this.note = '',
    this.scale = 1,
    this.isVip = false,
  });

  @override
  Widget build(BuildContext context) {
    final scale = this.scale;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isVip ? const Color(0xFFFFF6D6) : GameColors.paper,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isVip ? GameColors.yellow : GameColors.woodDark,
          width: isVip ? 3 : 2.5,
        ),
        boxShadow: [
          BoxShadow(
            color: (isVip ? GameColors.yellow : GameColors.ink)
                .withValues(alpha: isVip ? 0.35 : 0.2),
            blurRadius: isVip ? 6 : 0,
            offset: const Offset(2, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomerPortrait(
                emoji: customerEmoji,
                name: customerName,
                size: 42 * scale,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  customerName,
                  style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 18 * scale,
                      fontWeight: FontWeight.w800),
                ),
              ),
              if (isVip)
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: 8 * scale, vertical: 3 * scale),
                  decoration: BoxDecoration(
                    color: GameColors.yellow,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: GameColors.woodDark, width: 1.5),
                  ),
                  child: Text(
                    '👑 VIP · x2',
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 12 * scale,
                      fontWeight: FontWeight.w900,
                      color: GameColors.ink,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dialogue,
                    style:
                        TextStyle(fontSize: 20 * scale, height: 1.35),
                  ),
                  if (note.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        note,
                        style: TextStyle(
                          fontSize: 14 * scale,
                          fontStyle: FontStyle.italic,
                          color: GameColors.dim,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
