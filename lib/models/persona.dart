import 'package:flutter/foundation.dart';

/// Persona del sistema (`/api/personas/`).
@immutable
class Persona {
  const Persona({
    required this.idPersona,
    this.nombreCompleto,
    this.primerNombre,
    this.segundoNombre,
    this.primerApellido,
    this.segundoApellido,
    this.carnetIdentidad,
    this.numeroSolapin,
    this.idEstructura,
    this.nombreEstructura,
    this.nombreResponsabilidad,
    this.nombreRolUniversitario,
    this.idRolUniversitario,
    this.nombreUsuario,
    this.baja = false,
    this.fotoBase64,
    this.tieneFoto = false,
  });

  final String idPersona;
  final String? nombreCompleto;
  final String? primerNombre;
  final String? segundoNombre;
  final String? primerApellido;
  final String? segundoApellido;
  final String? carnetIdentidad;
  final String? numeroSolapin;
  final int? idEstructura;
  final String? nombreEstructura;
  final String? nombreResponsabilidad;
  final String? nombreRolUniversitario;
  final int? idRolUniversitario;

  /// Usuario del sistema (necesario para dirigir notificaciones).
  final String? nombreUsuario;
  final bool baja;
  final String? fotoBase64;

  /// Indicador del backend: la persona tiene foto en `tb_dpersona_foto`.
  ///
  /// El listado (`/api/personas/`) no envía la foto por rendimiento; este
  /// campo permite saber si vale la pena pedirla al detalle.
  final bool tieneFoto;

  /// La persona está activa si el backend no la marca de baja.
  bool get activa => !baja;

  String get nombre {
    final completo = nombreCompleto?.trim();
    if (completo != null && completo.isNotEmpty) return completo;
    final partes = [
      primerNombre,
      segundoNombre,
      primerApellido,
      segundoApellido,
    ].whereType<String>().where((p) => p.trim().isNotEmpty);
    return partes.isEmpty ? 'Sin nombre' : partes.join(' ');
  }

  factory Persona.fromJson(Map<String, dynamic> json) {
    return Persona(
      idPersona: (json['id_persona'] ?? '').toString(),
      nombreCompleto: _texto(json['nombre_completo']),
      primerNombre: _texto(json['primer_nombre']),
      segundoNombre: _texto(json['segundo_nombre']),
      primerApellido: _texto(json['primer_apellido']),
      segundoApellido: _texto(json['segundo_apellido']),
      carnetIdentidad: _texto(json['carnet_identidad']),
      numeroSolapin: _texto(json['numero_solapin']),
      idEstructura: _entero(json['id_estructura']),
      nombreEstructura: _texto(json['nombre_estructura']),
      nombreResponsabilidad: _texto(json['nombre_responsabilidad']),
      nombreRolUniversitario: _texto(json['nombre_rol_universitario']),
      idRolUniversitario: _entero(json['id_rol_universitario']),
      nombreUsuario: _texto(json['nombre_usuario'] ?? json['username']),
      baja: json['baja'] == true,
      fotoBase64: _texto(json['foto_base64']),
      tieneFoto: json['tiene_foto'] == true,
    );
  }

  /// Copia la persona cambiando solo los campos indicados.
  Persona copyWith({String? fotoBase64, bool? tieneFoto}) {
    return Persona(
      idPersona: idPersona,
      nombreCompleto: nombreCompleto,
      primerNombre: primerNombre,
      segundoNombre: segundoNombre,
      primerApellido: primerApellido,
      segundoApellido: segundoApellido,
      carnetIdentidad: carnetIdentidad,
      numeroSolapin: numeroSolapin,
      idEstructura: idEstructura,
      nombreEstructura: nombreEstructura,
      nombreResponsabilidad: nombreResponsabilidad,
      nombreRolUniversitario: nombreRolUniversitario,
      idRolUniversitario: idRolUniversitario,
      nombreUsuario: nombreUsuario,
      baja: baja,
      fotoBase64: fotoBase64 ?? this.fotoBase64,
      tieneFoto: tieneFoto ?? this.tieneFoto,
    );
  }

  static String? _texto(dynamic valor) {
    if (valor == null) return null;
    final texto = valor.toString().trim();
    return texto.isEmpty ? null : texto;
  }

  static int? _entero(dynamic valor) {
    if (valor is int) return valor;
    if (valor is num) return valor.toInt();
    return int.tryParse(valor?.toString() ?? '');
  }
}
