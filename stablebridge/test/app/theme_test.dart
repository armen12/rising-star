import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stablebridge/app/theme.dart';

void main() {
  group('SBColors', () {
    test('primary color is correct', () {
      expect(SBColors.primary, const Color(0xFF1A2B4A));
    });

    test('accent color is correct', () {
      expect(SBColors.accent, const Color(0xFF00C853));
    });

    test('background color is correct', () {
      expect(SBColors.background, const Color(0xFFF5F7FA));
    });

    test('error color is correct', () {
      expect(SBColors.error, const Color(0xFFFF3B30));
    });

    test('surface color is white', () {
      expect(SBColors.surface, const Color(0xFFFFFFFF));
    });
  });
}
