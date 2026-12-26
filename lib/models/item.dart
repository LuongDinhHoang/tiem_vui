class Item {
  final String id;
  final String name;
  final int tier;
  final int unlockAt;
  final String iconKind;
  final String iconValue;
  final String shortTrait;
  final List<String> traits;
  final String? image;

  const Item({
    required this.id,
    required this.name,
    required this.tier,
    required this.unlockAt,
    required this.iconKind,
    required this.iconValue,
    required this.shortTrait,
    required this.traits,
    this.image,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    final icon = json['icon'] as Map<String, dynamic>;
    return Item(
      id: json['id'] as String,
      name: json['name'] as String,
      tier: json['tier'] as int,
      unlockAt: json['unlockAt'] as int,
      iconKind: icon['kind'] as String,
      iconValue: icon['value'] as String,
      shortTrait: json['shortTrait'] as String,
      traits: (json['traits'] as List).map((e) => e as String).toList(),
      image: json['image'] as String?,
    );
  }
}
