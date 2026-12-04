import 'package:flutter/material.dart';

import '../config/theme.dart';

/// Área involucrada en una solicitud de baja.
///
/// Se obtiene de `GET /api/bajas/{id}/areas-confirmacion/`. El backend puede
/// devolver el estado como texto (`nombre_estado`, `estado`) o como id; aquí
/// se normalizan ambos casos.
@immutable
class AreaConfirmacion {
  const AreaConfirmacion({
    this.idArea,
    required this.nombreArea,
    this.idEstado,
    this.estadoEtiqueta,
    this.fecha,
    this.confirmada = false,
    this.usuarioConfirma,
  });

  final int? idArea;
  final String nombreArea;
  final int? idEstado;
  final String? estadoEtiqueta;
  final DateTime? fecha;

  /// `true` si el área ya confirmó la baja.
  final bool confirmada;

  /// Usuario que confirmó el área (solo cuando [confirmada] es `true`).
  final String? usuarioConfirma;

  /// Etiqueta del estado de confirmación: "Confirmada" o "Pendiente".
  String get etiquetaConfirmacion => confirmada ? 'Confirmada' : 'Pendiente';

  /// Color de la etiqueta: verde si confirmó, naranja si está pendiente.
  Color get colorConfirmacion =>
      confirmada ? AppPalette.success : AppPalette.warning;

  /// Etiqueta del estado del área. Si el backend no la envía se deduce del id
  /// y, en último caso, se asume "Pendiente".
  String get estado {
    final etiqueta = estadoEtiqueta?.trim();
    if (etiqueta != null && etiqueta.isNotEmpty) return etiqueta;
    if (idEstado != null) return _nombrePorId(idEstado!);
    return 'Pendiente';
  }

  /// Color del estado según la paleta de la aplicación y el diseño de Figma:
  /// Iniciada (verde), En Trámite (naranja), Finalizada (azul) y Baja/Pendiente
  /// (rojo).
  Color get colorEstado {
    switch (estado.toLowerCase()) {
      case 'iniciada':
        return AppPalette.success;
      case 'en trámite':
      case 'en tramite':
        return AppPalette.warning;
      case 'pendiente':
      case 'baja':
        return AppPalette.primary;
      case 'finalizada':
      case 'confirmada':
        return AppPalette.tertiary;
      case 'cancelada':
      case 'expirada':
        return AppPalette.textSecondary;
      default:
        return AppPalette.textSecondary;
    }
  }

  factory AreaConfirmacion.fromJson(Map<String, dynamic> json) {
    final confirmadaCruda = json['confirmada'];
    final estadoCrudo =
        json['nombre_estado'] ??
        json['estado'] ??
        json['estado_display'] ??
        json['nombre_estado_confirmacion'] ??
        (confirmadaCruda is bool
            ? (confirmadaCruda ? 'Finalizada' : 'Pendiente')
            : null);
    final estadoEsId =
        estadoCrudo is num ||
        int.tryParse(estadoCrudo?.toString() ?? '') != null;
    final etiqueta = estadoEsId ? null : estadoCrudo?.toString();
    final idEstado = _entero(
      json['id_estado'] ??
          json['id_estado_confirmacion'] ??
          (estadoEsId ? estadoCrudo : null),
    );
    // Estado resuelto con la misma regla que el getter `estado`, para que
    // `confirmada` y `estado` nunca se contradigan.
    final estadoResuelto =
        etiqueta ?? (idEstado == null ? null : _nombrePorId(idEstado));
    final usuarioCrudo = (json['nombre_usuario_confirma'] ??
            json['usuario_confirma'] ??
            json['usuario_confirmo'])
        ?.toString()
        .trim();

    return AreaConfirmacion(
      idArea: _entero(
        json['id_area'] ?? json['id_estructura'] ?? json['id_area_baja'],
      ),
      nombreArea:
          (json['nombre_area'] ??
                  json['nombre_estructura'] ??
                  json['area'] ??
                  'Área')
              .toString(),
      idEstado: idEstado,
      estadoEtiqueta: etiqueta,
      fecha: _fecha(
        json['fecha'] ?? json['fecha_confirmacion'] ?? json['fecha_registro'],
      ),
      confirmada: confirmadaCruda is bool
          ? confirmadaCruda
          : _esEtiquetaConfirmada(estadoResuelto),
      usuarioConfirma: (usuarioCrudo == null || usuarioCrudo.isEmpty)
          ? null
          : usuarioCrudo,
    );
  }

  static bool _esEtiquetaConfirmada(String? etiqueta) {
    switch (etiqueta?.trim().toLowerCase()) {
      case 'confirmada':
      case 'finalizada':
        return true;
      default:
        return false;
    }
  }

  static String _nombrePorId(int id) {
    switch (id) {
      case 1:
        return 'Iniciada';
      case 2:
        return 'En Trámite';
      case 3:
        return 'Finalizada';
      case 4:
        return 'Baja';
      case 5:
        return 'Cancelada';
      case 6:
        return 'Expirada';
      default:
        return 'Pendiente';
    }
  }

  static int? _entero(dynamic valor) {
    if (valor is int) return valor;
    if (valor is num) return valor.toInt();
    return int.tryParse(valor?.toString() ?? '');
  }

  static DateTime? _fecha(dynamic valor) {
    if (valor == null) return null;
    return DateTime.tryParse(valor.toString());
  }
}
