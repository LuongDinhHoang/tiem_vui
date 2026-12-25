import 'package:flutter/material.dart';

enum CustomerKind { grandma, grandpa, woman, man, girl, boy }

enum HairStyle { short, long, bun, baldSide, pigtails, curly }

enum Headwear { none, conical, cap }

/// Đặc tả ngoại hình một khách để painter vẽ.
class CustomerLook {
  final CustomerKind kind;
  final Color skin;
  final Color hair;
  final Color shirt;
  final HairStyle hairStyle;
  final Headwear headwear;
  final bool glasses;
  final bool mustache;
  final bool beard;
  final bool earrings;

  const CustomerLook({
    required this.kind,
    required this.skin,
    required this.hair,
    required this.shirt,
    required this.hairStyle,
    this.headwear = Headwear.none,
    this.glasses = false,
    this.mustache = false,
    this.beard = false,
    this.earrings = false,
  });
}

/// Ngoại hình riêng cho từng tên khách trong data.
const Map<String, CustomerLook> _named = {
  'Chị Lan': CustomerLook(
      kind: CustomerKind.woman,
      skin: Color(0xFFEBC9A2),
      hair: Color(0xFF8A3B2E),
      shirt: Color(0xFF4E7A8C),
      hairStyle: HairStyle.long,
      earrings: true),
  'Ông Sáu': CustomerLook(
      kind: CustomerKind.grandpa,
      skin: Color(0xFFE3BE93),
      hair: Color(0xFFCFC8B8),
      shirt: Color(0xFF5E7C86),
      hairStyle: HairStyle.baldSide,
      mustache: true),
  'Anh Tùng': CustomerLook(
      kind: CustomerKind.man,
      skin: Color(0xFFE7C39C),
      hair: Color(0xFF2B2119),
      shirt: Color(0xFF4F7942),
      hairStyle: HairStyle.short),
  'Anh Khôi': CustomerLook(
      kind: CustomerKind.man,
      skin: Color(0xFFDDB083),
      hair: Color(0xFF241B14),
      shirt: Color(0xFFB45F22),
      hairStyle: HairStyle.curly),
  'Chị Hằng': CustomerLook(
      kind: CustomerKind.woman,
      skin: Color(0xFFF0D0AC),
      hair: Color(0xFF231A12),
      shirt: Color(0xFFB07C8A),
      hairStyle: HairStyle.long,
      earrings: true),
  'Bác Phúc': CustomerLook(
      kind: CustomerKind.man,
      skin: Color(0xFFE3BE93),
      hair: Color(0xFF3A2E22),
      shirt: Color(0xFF8D6E63),
      hairStyle: HairStyle.baldSide,
      glasses: true),
  'Cô Thắm': CustomerLook(
      kind: CustomerKind.woman,
      skin: Color(0xFFEFCF9F),
      hair: Color(0xFF2B2119),
      shirt: Color(0xFFB23A2A),
      hairStyle: HairStyle.bun,
      earrings: true),
  'Anh Đức': CustomerLook(
      kind: CustomerKind.man,
      skin: Color(0xFFE7C39C),
      hair: Color(0xFF2B2119),
      shirt: Color(0xFF3E6B63),
      hairStyle: HairStyle.short,
      headwear: Headwear.cap),
  'Cậu Minh': CustomerLook(
      kind: CustomerKind.man,
      skin: Color(0xFFDEB183),
      hair: Color(0xFF241B14),
      shirt: Color(0xFF6E9E96),
      hairStyle: HairStyle.short),
  'Em Thảo': CustomerLook(
      kind: CustomerKind.girl,
      skin: Color(0xFFF2D6B4),
      hair: Color(0xFF2B2119),
      shirt: Color(0xFFC24F63),
      hairStyle: HairStyle.pigtails),
  'Cô Hoa': CustomerLook(
      kind: CustomerKind.woman,
      skin: Color(0xFFDDB083),
      hair: Color(0xFF2B2119),
      shirt: Color(0xFFA9743F),
      hairStyle: HairStyle.long,
      headwear: Headwear.conical),
  'Bà Năm': CustomerLook(
      kind: CustomerKind.grandma,
      skin: Color(0xFFE9C7A0),
      hair: Color(0xFFCBC4B4),
      shirt: Color(0xFFA9743F),
      hairStyle: HairStyle.bun,
      glasses: true),
  'Chị Dung': CustomerLook(
      kind: CustomerKind.woman,
      skin: Color(0xFFEBC9A2),
      hair: Color(0xFF3A2E22),
      shirt: Color(0xFF6B5B7A),
      hairStyle: HairStyle.curly,
      earrings: true),
  'Chú Ba': CustomerLook(
      kind: CustomerKind.man,
      skin: Color(0xFFE3BE93),
      hair: Color(0xFF241B14),
      shirt: Color(0xFF8A7B3F),
      hairStyle: HairStyle.short,
      mustache: true),
  'Cô Yến': CustomerLook(
      kind: CustomerKind.woman,
      skin: Color(0xFFF0D0AC),
      hair: Color(0xFFD9D3C6),
      shirt: Color(0xFF8A3B4E),
      hairStyle: HairStyle.bun,
      earrings: true),
  'Bác Tư': CustomerLook(
      kind: CustomerKind.man,
      skin: Color(0xFFDEB183),
      hair: Color(0xFF4A3B2A),
      shirt: Color(0xFF3B4B6B),
      hairStyle: HairStyle.short,
      beard: true),
};

CustomerKind kindFor(String emoji, String name) {
  if (emoji.contains('👵')) return CustomerKind.grandma;
  if (emoji.contains('👴')) return CustomerKind.grandpa;
  if (emoji.contains('👧')) return CustomerKind.girl;
  if (emoji.contains('👦')) return CustomerKind.boy;
  if (emoji.contains('👩')) return CustomerKind.woman;
  if (emoji.contains('👨') || emoji.contains('🧔')) return CustomerKind.man;
  const female = ['Chị', 'Cô', 'Bà', 'Em', 'Mợ', 'Dì'];
  const male = ['Anh', 'Chú', 'Ông', 'Cậu', 'Bác'];
  if (female.any(name.startsWith)) return CustomerKind.woman;
  if (male.any(name.startsWith)) return CustomerKind.man;
  return CustomerKind.woman;
}

CustomerLook lookFor(String name, String emoji) {
  final named = _named[name];
  if (named != null) return named;
  // Khách lạ: dựng look mặc định theo loại.
  final kind = kindFor(emoji, name);
  const skin = Color(0xFFE7C39C);
  const darkHair = Color(0xFF2B2119);
  return switch (kind) {
    CustomerKind.grandma => const CustomerLook(
        kind: CustomerKind.grandma,
        skin: Color(0xFFE9C7A0),
        hair: Color(0xFFCBC4B4),
        shirt: Color(0xFFA9743F),
        hairStyle: HairStyle.bun,
        glasses: true),
    CustomerKind.grandpa => const CustomerLook(
        kind: CustomerKind.grandpa,
        skin: Color(0xFFE3BE93),
        hair: Color(0xFFCFC8B8),
        shirt: Color(0xFF5E7C86),
        hairStyle: HairStyle.baldSide,
        mustache: true),
    CustomerKind.girl => const CustomerLook(
        kind: CustomerKind.girl,
        skin: Color(0xFFF2D6B4),
        hair: darkHair,
        shirt: Color(0xFFC24F63),
        hairStyle: HairStyle.pigtails),
    CustomerKind.boy => const CustomerLook(
        kind: CustomerKind.boy,
        skin: skin,
        hair: darkHair,
        shirt: Color(0xFF4E7A8C),
        hairStyle: HairStyle.short),
    CustomerKind.man => const CustomerLook(
        kind: CustomerKind.man,
        skin: skin,
        hair: darkHair,
        shirt: Color(0xFF4F7942),
        hairStyle: HairStyle.short),
    CustomerKind.woman => const CustomerLook(
        kind: CustomerKind.woman,
        skin: Color(0xFFEBC9A2),
        hair: darkHair,
        shirt: Color(0xFFB07C8A),
        hairStyle: HairStyle.long),
  };
}
