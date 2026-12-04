import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xabal_gestiona/config/theme.dart';
import 'package:xabal_gestiona/models/estado_solicitud.dart';

/// Relación de contraste WCAG entre dos colores opacos.
double _contraste(Color a, Color b) {
  final l1 = a.computeLuminance();
  final l2 = b.computeLuminance();
  final mayor = l1 > l2 ? l1 : l2;
  final menor = l1 > l2 ? l2 : l1;
  return (mayor + 0.05) / (menor + 0.05);
}

void main() {
  group('AppPalette', () {
    test('conserva los colores de marca aprobados', () {
      expect(AppPalette.primary, const Color(0xFFB5202A));
      expect(AppPalette.secondary, const Color(0xFF1B396A));
      expect(AppPalette.accent, const Color(0xFFE9772A));
      expect(AppPalette.brandRed, const Color(0xFFD9382E));
    });

    test('los pares principales cumplen contraste AA', () {
      expect(
        _contraste(AppPalette.onPrimary, AppPalette.primary),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contraste(AppPalette.onSecondary, AppPalette.secondary),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contraste(AppPalette.textBody, AppPalette.surfaceAlt),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contraste(AppPalette.textMuted, AppPalette.surface),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contraste(AppPalette.tertiary, AppPalette.surface),
        greaterThanOrEqualTo(4.5),
      );
    });

    test('el terracota no admite texto blanco', () {
      expect(
        _contraste(Colors.white, AppPalette.accent),
        lessThan(4.5),
        reason: 'Debe usarse onAccent (oscuro) sobre el terracota',
      );
      expect(
        _contraste(AppPalette.onAccent, AppPalette.accent),
        greaterThanOrEqualTo(4.5),
      );
    });

    test('los badges de estado cumplen contraste AA', () {
      for (final estado in EstadoSolicitud.values) {
        expect(
          _contraste(estado.color, estado.colorFondo),
          greaterThanOrEqualTo(4.5),
          reason: 'El badge ${estado.etiqueta} no es legible',
        );
      }
    });
  });
}
