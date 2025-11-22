import 'package:flutter/material.dart';

class TextStyleFactory {
  TextStyleFactory._();
  static final Map<String, TextStyle> _cache = {};

  static TextStyle getTextStyle({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
  }) {
    final key = '${color?.toARGB32()}_${fontSize}_${fontWeight?.index}';
    return _cache.putIfAbsent(
      key,
      () => TextStyle(color: color, fontSize: fontSize, fontWeight: fontWeight),
    );
  }
}
