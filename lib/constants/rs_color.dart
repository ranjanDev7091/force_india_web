import 'dart:math';

class Color {
  final int value;

  const Color(this.value);

  int get alpha => (0xff000000 & value) >> 24;
  int get red => (0x00ff0000 & value) >> 16;
  int get green => (0x0000ff00 & value) >> 8;
  int get blue => (0x000000ff & value) >> 0;

  double get opacity => alpha / 255.0;

  String toHex() {
    return '#${(value & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }

  String toRgba([double? overrideOpacity]) {
    final op = overrideOpacity ?? opacity;
    return 'rgba($red, $green, $blue, ${op.toStringAsFixed(2)})';
  }

  @override
  String toString() => toHex();

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Color && other.value == value);

  @override
  int get hashCode => value.hashCode;
}

class MaterialColor extends Color {
  final Map<int, Color> _swatch;

  const MaterialColor(super.value, this._swatch);

  Color? operator [](int index) => _swatch[index];
}

class LinearGradient {
  final List<Color> colors;
  final String direction;

  const LinearGradient({
    required this.colors,
    this.direction = 'to bottom',
  });

  String toCss() {
    final colorStrs = colors.map((c) => c.toHex()).join(', ');
    return 'linear-gradient($direction, $colorStrs)';
  }

  @override
  String toString() => toCss();
}

class RSColor {
  static const MaterialColor materialPrimaryColor = MaterialColor(
    0xFFC8322B, // FORCE Brand Crimson Red
    <int, Color>{
      50: Color(0xFFFBE9E8),
      100: Color(0xFFF5C8C5),
      200: Color(0xFFEEA39E),
      300: Color(0xFFE77E77),
      400: Color(0xFFE1625A),
      500: Color(0xFFC8322B),
      600: Color(0xFFB52B25),
      700: Color(0xFF9E221D),
      800: Color(0xFF871B17),
      900: Color(0xFF66110E),
    },
  );

  static final List<Color> _primaries = [
    const Color(0xFFF44336),
    const Color(0xFFE91E63),
    const Color(0xFF9C27B0),
    const Color(0xFF673AB7),
    const Color(0xFF3F51B5),
    const Color(0xFF2196F3),
    const Color(0xFF03A9F4),
    const Color(0xFF00BCD4),
    const Color(0xFF009688),
    const Color(0xFF4CAF50),
    const Color(0xFF8BC34A),
    const Color(0xFFCDDC39),
    const Color(0xFFFFEB3B),
    const Color(0xFFFFC107),
    const Color(0xFFFF9800),
    const Color(0xFFFF5722),
    const Color(0xFF795548),
    const Color(0xFF607D8B),
  ];

  MaterialColor get randomColor =>
      MaterialColor(_primaries[Random().nextInt(_primaries.length)].value, const {});

  // ==========================================
  // FORCE INDIA BRAND COLORS (FROM LOGO)
  // ==========================================
  static const Color forceRed = Color(0xFFC8322B);         // Primary Brand Red (Logo)
  static const Color forceRedHover = Color(0xFF9E221D);    // Button / Link Hover
  static const Color forceRedSoft = Color(0xFFFBE9E8);     // Light Red Badge / Ticker BG
  static const Color forceCharcoal = Color(0xFF1A1A1A);    // TopBar, Footer & Tagline Black
  static const Color forceSlate = Color(0xFF33383E);       // Secondary Dark Header / Nav
  static const Color forceCrosshair = Color(0xFF5A626A);   // Crosshair Accent & Meta Icons
  static const Color forceLightBg = Color(0xFFF8F9FA);     // Page Section Off-White BG
  static const Color forceCardBg = Color(0xFFFFFFFF);      // Pure White Card BG
  static const Color forceTextDark = Color(0xFF14171A);    // Main Headlines
  static const Color forceTextMuted = Color(0xFF5C646C);   // Subtitles & Excerpts
  static const Color forceBorder = Color(0xFFE2E6EA);      // Crisp Editorial Borders
  static const Color forceFooterText = Color(0xFFD1D5DB);  // Footer Links & Text

  static LinearGradient primaryGradient = const LinearGradient(
    colors: [forceRed, forceRedHover],
    direction: 'to right',
  );

  // ==========================================
  // EXISTING COMMON COLORS (PRESERVED)
  // ==========================================
  static const Color transparent = Color(0x00000000);
  static const Color error = Color(0xFFD00E0E);
  static const Color success = Color(0xFF16AE26);
  static const Color warning = Color(0xFFEB8600);
  static const Color white = Color(0xFFFFFFFF);
  static const Color cbtGrey = Color(0xFFABA8A8);

  static const Color borderSideColor = Color(0x42000000);
  static Color get borderSideFocusedColor => forceRed;
  static MaterialColor get primaryColor => materialPrimaryColor;

  static Color? colorFromHex(String? hex) {
    if (hex?.isNotEmpty ?? false) {
      final clean = hex!.replaceAll('#', '').trim();
      return Color(int.parse(clean.length == 6 ? clean : clean.substring(0, 6), radix: 16) + 0xFF000000);
    }
    return null;
  }
}