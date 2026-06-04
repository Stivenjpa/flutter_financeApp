import 'package:flutter/material.dart';

extension HexColor on String {
  Color toColor() {
    try {
      final buffer = StringBuffer();
      if (length == 6 || length == 7) buffer.write('ff');
      buffer.write(replaceFirst('#', ''));
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (_) {
      return const Color(0xFFD4AF37);
    }
  }
}
