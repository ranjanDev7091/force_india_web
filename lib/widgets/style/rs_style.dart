import 'package:force_india_web/constants/rs_color.dart';

typedef AppColor = Color;

extension ColorCssHelper on AppColor {
  String get toCss => toHex();
}

class FontWeight {
  final String value;
  const FontWeight(this.value);

  static const w100 = FontWeight('100');
  static const w200 = FontWeight('200');
  static const w300 = FontWeight('300');
  static const normal = FontWeight('400');
  static const w400 = FontWeight('400');
  static const w500 = FontWeight('500');
  static const w600 = FontWeight('600');
  static const bold = FontWeight('700');
  static const w700 = FontWeight('700');
  static const w800 = FontWeight('800');
  static const w900 = FontWeight('900');
}

enum TextAlign { left, right, center, justify, start, end }

class EdgeInsets {
  final String cssValue;
  const EdgeInsets(this.cssValue);

  static const zero = EdgeInsets('0px');

  static EdgeInsets symmetric({double vertical = 0, double horizontal = 0}) {
    return EdgeInsets('${vertical}px ${horizontal}px');
  }

  static EdgeInsets only({
    double left = 0,
    double right = 0,
    double top = 0,
    double bottom = 0,
  }) {
    return EdgeInsets('${top}px ${right}px ${bottom}px ${left}px');
  }

  static EdgeInsets all(double value) {
    return EdgeInsets('${value}px');
  }

  @override
  String toString() => cssValue;
}

/// Editorial Serif Fonts (News Headlines, Section Titles, Hero Overlay)
mixin AppFontsEditorial {
  static const String serifRegular = "'Merriweather', 'Georgia', serif";
  static const String serifMedium = "'Merriweather', 'Georgia', serif";
  static const String serifSemiBold = "'Merriweather', 'Georgia', serif";
  static const String serifBold = "'Merriweather', 'Georgia', serif";
}

/// Clean Sans-Serif Fonts (Navbar, Excerpts, Dates, Author Meta, Buttons)
mixin AppFontsPjs {
  static const String pjsRegular = "'PlusJakartaSansRegular', 'Open Sans', sans-serif";
  static const String pjsMedium = "'PlusJakartaSansMedium', 'Open Sans', sans-serif";
  static const String pjsSemiBold = "'PlusJakartaSansSemiBold', 'Open Sans', sans-serif";
  static const String pjsBold = "'PlusJakartaSansBold', 'Open Sans', sans-serif";
  static const String pjsLight = "'PlusJakartaSansLight', 'Open Sans', sans-serif";
  static const String pjsThin = "'PlusJakartaSansThin', 'Open Sans', sans-serif";
}

/// Editorial Serif Styles (Use for Headings & Article Titles)
enum TStyle {
  f10_B, f10_S, f10_M, f10_R,
  f11_B, f11_S, f11_M, f11_R,
  f12_B, f12_S, f12_M, f12_R,
  f14_B, f14_S, f14_M, f14_R,
  f16_B, f16_S, f16_M, f16_R,
  f18_B, f18_S, f18_M, f18_R,
  f20_B, f20_S, f20_M, f20_R,
  f22_B, f22_R, f24_B, f24_R,
  f26_B, f26_R, f28_B, f28_R,
  f30_B, f32_B, f36_B
}

extension TextStylesHandler on TStyle {
  String get style {
    return _TextStyles.stylesMap[this]!
        .entries
        .map((e) => '${e.key}: ${e.value}')
        .join('; ') + ';';
  }

  String styleWith({
    AppColor? color,
    String fontFamily = "",
    FontWeight? fontWeight,
    double? fontSize,
    double? lineHeight,
  }) {
    var map = Map<String, String>.from(_TextStyles.stylesMap[this]!);
    if (color != null) map['color'] = color.toCss;
    if (fontFamily.isNotEmpty) map['font-family'] = fontFamily;
    if (fontWeight != null) map['font-weight'] = fontWeight.value;
    if (fontSize != null) map['font-size'] = '${fontSize}px';
    if (lineHeight != null) map['line-height'] = lineHeight.toString();

    return map.entries.map((e) => '${e.key}: ${e.value}').join('; ') + ';';
  }
}

abstract class _TextStyles implements AppFontsEditorial {
  static Map<String, String> _build(
      String family,
      double size, {
        FontWeight? weight,
        double? height,
      }) {
    var map = <String, String>{
      'font-family': family,
      'font-size': '${size}px',
      'color': RSColor.forceTextDark.toCss,
    };
    if (weight != null) map['font-weight'] = weight.value;
    if (height != null) map['line-height'] = height.toString();
    return map;
  }

  static final Map<TStyle, Map<String, String>> stylesMap = {
    TStyle.f10_R: _build(AppFontsEditorial.serifRegular, 10, weight: FontWeight.normal),
    TStyle.f10_M: _build(AppFontsEditorial.serifMedium, 10, weight: FontWeight.w500),
    TStyle.f10_S: _build(AppFontsEditorial.serifSemiBold, 10, weight: FontWeight.w600),
    TStyle.f10_B: _build(AppFontsEditorial.serifBold, 10, weight: FontWeight.bold),

    TStyle.f11_R: _build(AppFontsEditorial.serifRegular, 11, weight: FontWeight.normal),
    TStyle.f11_M: _build(AppFontsEditorial.serifMedium, 11, weight: FontWeight.w500),
    TStyle.f11_S: _build(AppFontsEditorial.serifSemiBold, 11, weight: FontWeight.w600),
    TStyle.f11_B: _build(AppFontsEditorial.serifBold, 11, weight: FontWeight.bold),

    TStyle.f12_R: _build(AppFontsEditorial.serifRegular, 12, weight: FontWeight.normal),
    TStyle.f12_M: _build(AppFontsEditorial.serifMedium, 12, weight: FontWeight.w500),
    TStyle.f12_S: _build(AppFontsEditorial.serifSemiBold, 12, weight: FontWeight.w600),
    TStyle.f12_B: _build(AppFontsEditorial.serifBold, 12, weight: FontWeight.bold),

    TStyle.f14_R: _build(AppFontsEditorial.serifRegular, 14, weight: FontWeight.normal, height: 1.4),
    TStyle.f14_M: _build(AppFontsEditorial.serifMedium, 14, weight: FontWeight.w500, height: 1.4),
    TStyle.f14_S: _build(AppFontsEditorial.serifSemiBold, 14, weight: FontWeight.w600, height: 1.35),
    TStyle.f14_B: _build(AppFontsEditorial.serifBold, 14, weight: FontWeight.bold, height: 1.35),

    TStyle.f16_R: _build(AppFontsEditorial.serifRegular, 16, weight: FontWeight.normal, height: 1.4),
    TStyle.f16_M: _build(AppFontsEditorial.serifMedium, 16, weight: FontWeight.w500, height: 1.4),
    TStyle.f16_S: _build(AppFontsEditorial.serifSemiBold, 16, weight: FontWeight.w600, height: 1.35),
    TStyle.f16_B: _build(AppFontsEditorial.serifBold, 16, weight: FontWeight.bold, height: 1.35),

    TStyle.f18_R: _build(AppFontsEditorial.serifRegular, 18, weight: FontWeight.normal, height: 1.35),
    TStyle.f18_M: _build(AppFontsEditorial.serifMedium, 18, weight: FontWeight.w500, height: 1.35),
    TStyle.f18_S: _build(AppFontsEditorial.serifSemiBold, 18, weight: FontWeight.w600, height: 1.3),
    TStyle.f18_B: _build(AppFontsEditorial.serifBold, 18, weight: FontWeight.bold, height: 1.3),

    TStyle.f20_R: _build(AppFontsEditorial.serifRegular, 20, weight: FontWeight.normal, height: 1.3),
    TStyle.f20_M: _build(AppFontsEditorial.serifMedium, 20, weight: FontWeight.w500, height: 1.3),
    TStyle.f20_S: _build(AppFontsEditorial.serifSemiBold, 20, weight: FontWeight.w600, height: 1.3),
    TStyle.f20_B: _build(AppFontsEditorial.serifBold, 20, weight: FontWeight.bold, height: 1.3),

    TStyle.f22_R: _build(AppFontsEditorial.serifRegular, 22, weight: FontWeight.normal, height: 1.3),
    TStyle.f22_B: _build(AppFontsEditorial.serifBold, 22, weight: FontWeight.bold, height: 1.3),
    TStyle.f24_R: _build(AppFontsEditorial.serifRegular, 24, weight: FontWeight.normal, height: 1.25),
    TStyle.f24_B: _build(AppFontsEditorial.serifBold, 24, weight: FontWeight.bold, height: 1.25),
    TStyle.f26_R: _build(AppFontsEditorial.serifRegular, 26, weight: FontWeight.normal, height: 1.25),
    TStyle.f26_B: _build(AppFontsEditorial.serifBold, 26, weight: FontWeight.bold, height: 1.25),
    TStyle.f28_R: _build(AppFontsEditorial.serifRegular, 28, weight: FontWeight.normal, height: 1.2),
    TStyle.f28_B: _build(AppFontsEditorial.serifBold, 28, weight: FontWeight.bold, height: 1.2),
    TStyle.f30_B: _build(AppFontsEditorial.serifBold, 30, weight: FontWeight.bold, height: 1.2),
    TStyle.f32_B: _build(AppFontsEditorial.serifBold, 32, weight: FontWeight.bold, height: 1.2),
    TStyle.f36_B: _build(AppFontsEditorial.serifBold, 36, weight: FontWeight.bold, height: 1.15),
  };
}

/// Clean Sans-Serif Styles (Use for Navbar, Excerpts, Dates, Meta & Buttons)
enum PjsStyle {
  f10_B, f10_S, f10_M, f10_R, f10_L,
  f11_B, f11_S, f11_M, f11_R, f11_L,
  f12_B, f12_S, f12_M, f12_R, f12_L,
  f14_B, f14_S, f14_M, f14_R, f14_L,
  f16_B, f16_S, f16_M, f16_R, f16_L,
  f18_B, f18_S, f18_M, f18_R, f18_L,
  f20_B, f20_S, f20_M, f20_R, f20_L,
}

extension PjsTextStylesHandler on PjsStyle {
  String get style =>
      _PjsTextStyles.stylesMap[this]!
          .entries
          .map((e) => '${e.key}: ${e.value}')
          .join('; ') + ';';

  String styleWith({
    AppColor? color,
    String fontFamily = "",
    FontWeight? fontWeight,
    double? fontSize,
    double? lineHeight,
  }) {
    var map = Map<String, String>.from(_PjsTextStyles.stylesMap[this]!);
    if (color != null) map['color'] = color.toCss;
    if (fontFamily.isNotEmpty) map['font-family'] = fontFamily;
    if (fontWeight != null) map['font-weight'] = fontWeight.value;
    if (fontSize != null) map['font-size'] = '${fontSize}px';
    if (lineHeight != null) map['line-height'] = lineHeight.toString();
    return map.entries.map((e) => '${e.key}: ${e.value}').join('; ') + ';';
  }
}

abstract class _PjsTextStyles implements AppFontsPjs {
  static Map<String, String> _buildPjs(
      String family,
      double size, {
        FontWeight? weight,
        double? height,
      }) {
    var map = <String, String>{
      'font-family': family,
      'font-size': '${size}px',
      'color': RSColor.forceTextDark.toCss,
    };
    if (weight != null) map['font-weight'] = weight.value;
    if (height != null) map['line-height'] = height.toString();
    return map;
  }

  static final Map<PjsStyle, Map<String, String>> stylesMap = {
    PjsStyle.f10_L: _buildPjs(AppFontsPjs.pjsLight, 10, weight: FontWeight.w300),
    PjsStyle.f10_R: _buildPjs(AppFontsPjs.pjsRegular, 10, weight: FontWeight.normal),
    PjsStyle.f10_M: _buildPjs(AppFontsPjs.pjsMedium, 10, weight: FontWeight.w500),
    PjsStyle.f10_S: _buildPjs(AppFontsPjs.pjsSemiBold, 10, weight: FontWeight.w600),
    PjsStyle.f10_B: _buildPjs(AppFontsPjs.pjsBold, 10, weight: FontWeight.bold),

    PjsStyle.f11_L: _buildPjs(AppFontsPjs.pjsLight, 11, weight: FontWeight.w300),
    PjsStyle.f11_R: _buildPjs(AppFontsPjs.pjsRegular, 11, weight: FontWeight.normal),
    PjsStyle.f11_M: _buildPjs(AppFontsPjs.pjsMedium, 11, weight: FontWeight.w500),
    PjsStyle.f11_S: _buildPjs(AppFontsPjs.pjsSemiBold, 11, weight: FontWeight.w600),
    PjsStyle.f11_B: _buildPjs(AppFontsPjs.pjsBold, 11, weight: FontWeight.bold),

    PjsStyle.f12_L: _buildPjs(AppFontsPjs.pjsLight, 12, weight: FontWeight.w300),
    PjsStyle.f12_R: _buildPjs(AppFontsPjs.pjsRegular, 12, weight: FontWeight.normal),
    PjsStyle.f12_M: _buildPjs(AppFontsPjs.pjsMedium, 12, weight: FontWeight.w500),
    PjsStyle.f12_S: _buildPjs(AppFontsPjs.pjsSemiBold, 12, weight: FontWeight.w600),
    PjsStyle.f12_B: _buildPjs(AppFontsPjs.pjsBold, 12, weight: FontWeight.bold),

    PjsStyle.f14_L: _buildPjs(AppFontsPjs.pjsLight, 14, weight: FontWeight.w300, height: 1.5),
    PjsStyle.f14_R: _buildPjs(AppFontsPjs.pjsRegular, 14, weight: FontWeight.normal, height: 1.5),
    PjsStyle.f14_M: _buildPjs(AppFontsPjs.pjsMedium, 14, weight: FontWeight.w500, height: 1.45),
    PjsStyle.f14_S: _buildPjs(AppFontsPjs.pjsSemiBold, 14, weight: FontWeight.w600, height: 1.45),
    PjsStyle.f14_B: _buildPjs(AppFontsPjs.pjsBold, 14, weight: FontWeight.bold, height: 1.45),

    PjsStyle.f16_L: _buildPjs(AppFontsPjs.pjsLight, 16, weight: FontWeight.w300, height: 1.5),
    PjsStyle.f16_R: _buildPjs(AppFontsPjs.pjsRegular, 16, weight: FontWeight.normal, height: 1.5),
    PjsStyle.f16_M: _buildPjs(AppFontsPjs.pjsMedium, 16, weight: FontWeight.w500, height: 1.45),
    PjsStyle.f16_S: _buildPjs(AppFontsPjs.pjsSemiBold, 16, weight: FontWeight.w600, height: 1.45),
    PjsStyle.f16_B: _buildPjs(AppFontsPjs.pjsBold, 16, weight: FontWeight.bold, height: 1.45),

    PjsStyle.f18_L: _buildPjs(AppFontsPjs.pjsLight, 18, weight: FontWeight.w300),
    PjsStyle.f18_R: _buildPjs(AppFontsPjs.pjsRegular, 18, weight: FontWeight.normal),
    PjsStyle.f18_M: _buildPjs(AppFontsPjs.pjsMedium, 18, weight: FontWeight.w500),
    PjsStyle.f18_S: _buildPjs(AppFontsPjs.pjsSemiBold, 18, weight: FontWeight.w600),
    PjsStyle.f18_B: _buildPjs(AppFontsPjs.pjsBold, 18, weight: FontWeight.bold),

    PjsStyle.f20_L: _buildPjs(AppFontsPjs.pjsLight, 20, weight: FontWeight.w300),
    PjsStyle.f20_R: _buildPjs(AppFontsPjs.pjsRegular, 20, weight: FontWeight.normal),
    PjsStyle.f20_M: _buildPjs(AppFontsPjs.pjsMedium, 20, weight: FontWeight.w500),
    PjsStyle.f20_S: _buildPjs(AppFontsPjs.pjsSemiBold, 20, weight: FontWeight.w600),
    PjsStyle.f20_B: _buildPjs(AppFontsPjs.pjsBold, 20, weight: FontWeight.bold),
  };
}

abstract class RSStyle {
  static String rsDecoration({
    AppColor? fillColor,
    bool isFilled = false,
    bool displayBorder = true,
    double radius = 0.0,
    AppColor? borderColor,
    AppColor? focusColor,
  }) {
    fillColor ??= RSColor.white;
    borderColor ??= RSColor.borderSideColor;
    return 'padding: 8px 15px; background-color: ${isFilled ? fillColor.toCss : 'transparent'}; border-radius: ${radius}px; border: ${displayBorder ? '1.2px solid ${borderColor.toCss}' : 'none'}; box-sizing: border-box;';
  }

  static String raisedButtonStyle(AppColor color) {
    return 'background-color: ${color.toCss}; padding: 10px 18px; border-radius: 4px; border: none; cursor: pointer; color: ${RSColor.white.toCss}; font-family: ${AppFontsPjs.pjsBold}; font-weight: bold; font-size: 13px; letter-spacing: 0.04em; text-transform: uppercase; display: inline-flex; align-items: center; justify-content: center;';
  }
}