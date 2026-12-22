import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';

class AvatarConfig {
  final int bodyType; // 0=female, 1=male / presentation index
  final Color skinColor;

  // Separate face shape from eyes so Face and Eyes do not affect each other.
  final int faceShape; // 0=oval, 1=round, 2=heart

  final int hairStyle; // 0=short, 1=medium, 2=long, 3=buzz, 4=curly, 5=ponytail, 6=braids, 7=afro, 8=bald
  final Color hairColor;

  final int shirtStyle; // 0=tee, 1=hoodie, 2=tank, 3=formal, 4=jacket, 5=crop top
  final Color shirtColor;

  final int pantsStyle; // 0=jeans, 1=shorts, 2=joggers
  final Color pantsColor;

  final int shoeStyle; // 0=sneakers, 1=boots, 2=sandals
  final Color shoeColor;

  final List<String> accessories; // sunglasses, chain, hat, earring, watch, backpack, headband, glassesRound, glassesSquare

  final int eyeStyle; // 0=round, 1=almond, 2=narrow, 3=wide, 4=sleepy
  final int smileStyle; // 0=happy, 1=neutral, 2=smirk, 3=gentle

  const AvatarConfig({
    this.bodyType = 1,
    this.skinColor = const Color(0xFFF5CBA7),
    this.faceShape = 0,
    this.hairStyle = 0,
    this.hairColor = const Color(0xFF3E2723),
    this.shirtStyle = 0,
    this.shirtColor = const Color(0xFF7986CB),
    this.pantsStyle = 0,
    this.pantsColor = const Color(0xFF455A64),
    this.shoeStyle = 0,
    this.shoeColor = const Color(0xFFEEEEEE),
    this.accessories = const [],
    this.eyeStyle = 0,
    this.smileStyle = 0,
  });

  AvatarConfig copyWith({
    int? bodyType,
    Color? skinColor,
    int? faceShape,
    int? hairStyle,
    Color? hairColor,
    int? shirtStyle,
    Color? shirtColor,
    int? pantsStyle,
    Color? pantsColor,
    int? shoeStyle,
    Color? shoeColor,
    List<String>? accessories,
    int? eyeStyle,
    int? smileStyle,
  }) {
    return AvatarConfig(
      bodyType: bodyType ?? this.bodyType,
      skinColor: skinColor ?? this.skinColor,
      faceShape: faceShape ?? this.faceShape,
      hairStyle: hairStyle ?? this.hairStyle,
      hairColor: hairColor ?? this.hairColor,
      shirtStyle: shirtStyle ?? this.shirtStyle,
      shirtColor: shirtColor ?? this.shirtColor,
      pantsStyle: pantsStyle ?? this.pantsStyle,
      pantsColor: pantsColor ?? this.pantsColor,
      shoeStyle: shoeStyle ?? this.shoeStyle,
      shoeColor: shoeColor ?? this.shoeColor,
      accessories: accessories ?? this.accessories,
      eyeStyle: eyeStyle ?? this.eyeStyle,
      smileStyle: smileStyle ?? this.smileStyle,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'bodyType': bodyType,
      'skinColor': skinColor.toARGB32(),
      'faceShape': faceShape,
      'hairStyle': hairStyle,
      'hairColor': hairColor.toARGB32(),
      'shirtStyle': shirtStyle,
      'shirtColor': shirtColor.toARGB32(),
      'pantsStyle': pantsStyle,
      'pantsColor': pantsColor.toARGB32(),
      'shoeStyle': shoeStyle,
      'shoeColor': shoeColor.toARGB32(),
      'accessories': accessories,
      'eyeStyle': eyeStyle,
      'smileStyle': smileStyle,
    };
  }

  factory AvatarConfig.fromMap(Map<String, dynamic> map) {
    return AvatarConfig(
      bodyType: (map['bodyType'] as num?)?.toInt() ?? 1,
      skinColor: Color((map['skinColor'] as num?)?.toInt() ?? 0xFFF5CBA7),
      faceShape: (map['faceShape'] as num?)?.toInt() ?? 0,
      hairStyle: (map['hairStyle'] as num?)?.toInt() ?? 0,
      hairColor: Color((map['hairColor'] as num?)?.toInt() ?? 0xFF3E2723),
      shirtStyle: (map['shirtStyle'] as num?)?.toInt() ?? 0,
      shirtColor: Color((map['shirtColor'] as num?)?.toInt() ?? 0xFF7986CB),
      pantsStyle: (map['pantsStyle'] as num?)?.toInt() ?? 0,
      pantsColor: Color((map['pantsColor'] as num?)?.toInt() ?? 0xFF455A64),
      shoeStyle: (map['shoeStyle'] as num?)?.toInt() ?? 0,
      shoeColor: Color((map['shoeColor'] as num?)?.toInt() ?? 0xFFEEEEEE),
      accessories: (map['accessories'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .where((e) => e.trim().isNotEmpty)
              .toList() ??
          <String>[],
      eyeStyle: (map['eyeStyle'] as num?)?.toInt() ?? 0,
      smileStyle: (map['smileStyle'] as num?)?.toInt() ?? 0,
    );
  }

  /// Convert to JSON string for storage.
  String toJsonString() {
    return jsonEncode(toMap());
  }

  /// Create from JSON string.
  static AvatarConfig fromJsonString(String json) {
    try {
      final decoded = jsonDecode(json);
      if (decoded is Map<String, dynamic>) {
        return AvatarConfig.fromMap(decoded);
      }
      if (decoded is Map) {
        return AvatarConfig.fromMap(Map<String, dynamic>.from(decoded));
      }
    } catch (_) {
      // If old saved data is broken, fall back safely.
    }

    return const AvatarConfig();
  }

  /// Create a random avatar configuration.
  static AvatarConfig random() {
    final random = Random();

    final colors = [
      const Color(0xFFF5CBA7),
      const Color(0xFFE0B59A),
      const Color(0xFFC5886A),
      const Color(0xFF8D6E63),
      const Color(0xFF6D4C41),
    ];

    final hairColors = [
      const Color(0xFF1A1A1A),
      const Color(0xFF3E2723),
      const Color(0xFF795548),
      const Color(0xFFD4A574),
      const Color(0xFFB71C1C),
      const Color(0xFF7986CB),
      const Color(0xFFEC407A),
    ];

    final shirtColors = [
      const Color(0xFF7986CB),
      const Color(0xFFFFA726),
      const Color(0xFF66BB6A),
      const Color(0xFFEF5350),
      const Color(0xFFAB47BC),
    ];

    return AvatarConfig(
      bodyType: random.nextInt(3),
      skinColor: colors[random.nextInt(colors.length)],
      faceShape: random.nextInt(3),
      hairStyle: random.nextInt(9),
      hairColor: hairColors[random.nextInt(hairColors.length)],
      shirtStyle: random.nextInt(6),
      shirtColor: shirtColors[random.nextInt(shirtColors.length)],
      pantsStyle: random.nextInt(3),
      pantsColor: const Color(0xFF455A64),
      shoeStyle: random.nextInt(3),
      shoeColor: const Color(0xFFEEEEEE),
      accessories: const [],
      eyeStyle: random.nextInt(5),
      smileStyle: random.nextInt(4),
    );
  }

  // Getters used in avatar customization / renderer.
  int get presentation => bodyType;

  int get skinTone => 0; // Derived from skinColor.

  int get mouthStyle => smileStyle;

  int get accessory => accessories.isNotEmpty ? 1 : 0;

  int get clothing => shirtStyle;

  int get clothingColor => 0; // Simplified for compatibility.

  static const List<Color> skinColors = [
    Color(0xFFFDE7C8), // fair
    Color(0xFFF5CBA7), // light
    Color(0xFFD4A574), // medium
    Color(0xFFA0724A), // tan
    Color(0xFF6B4226), // brown
    Color(0xFF3E2115), // dark
  ];

  static const List<Color> hairColors = [
    Color(0xFF1A1A1A), // black
    Color(0xFF3E2723), // dark brown
    Color(0xFF795548), // brown
    Color(0xFFD4A574), // blonde
    Color(0xFFB71C1C), // red
    Color(0xFF7986CB), // blue
    Color(0xFFEC407A), // pink
  ];

  static const List<Color> shirtColors = [
    Color(0xFF7986CB), // indigo
    Color(0xFFEF5350), // red
    Color(0xFF66BB6A), // green
    Color(0xFFFFCA28), // yellow
    Color(0xFF42A5F5), // blue
    Color(0xFFAB47BC), // purple
    Color(0xFFEEEEEE), // white
    Color(0xFF212121), // black
  ];

  static const List<Color> pantsColors = [
    Color(0xFF455A64), // dark blue
    Color(0xFF212121), // black
    Color(0xFF795548), // brown
    Color(0xFF37474F), // charcoal
    Color(0xFF1565C0), // blue jeans
    Color(0xFFBDBDBD), // grey
  ];

  static const List<Color> shoeColors = [
    Color(0xFFEEEEEE), // white
    Color(0xFF212121), // black
    Color(0xFFEF5350), // red
    Color(0xFF42A5F5), // blue
    Color(0xFF66BB6A), // green
  ];

  static const List<String> hairStyleNames = [
    'Short',
    'Medium',
    'Long',
    'Buzz',
    'Curly',
    'Ponytail',
    'Braids',
    'Afro',
    'Bald',
  ];

  static const List<String> shirtStyleNames = [
    'T-Shirt',
    'Hoodie',
    'Tank',
    'Formal',
    'Jacket',
    'Crop Top',
  ];

  static const List<String> pantsStyleNames = ['Jeans', 'Shorts', 'Joggers'];

  static const List<String> shoeStyleNames = ['Sneakers', 'Boots', 'Sandals'];

  static const List<String> eyeStyleNames = [
    'Round',
    'Almond',
    'Narrow',
    'Wide',
    'Sleepy',
  ];

  static const List<String> smileStyleNames = [
    'Happy',
    'Neutral',
    'Smirk',
    'Gentle',
  ];

  static const List<String> accessoryNames = [
    'sunglasses',
    'chain',
    'hat',
    'earring',
    'watch',
    'backpack',
    'headband',
    'glassesRound',
    'glassesSquare',
  ];
}
