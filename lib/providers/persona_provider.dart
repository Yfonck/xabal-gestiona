import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../models/api_error.dart';
import '../models/filtros_persona.dart';
import '../models/persona.dart';
import '../services/persona_service.dart';

/// Provider de búsqueda de personas (HU04) y selector de la HU03.
class PersonaProvider extends ChangeNotifier {
  PersonaProvider({PersonaService? servicio})
      : _servicio = servicio ?? PersonaService();

  final PersonaService _servicio;

  static const int tamanoPagina = 20;

  final List<Persona> _personas = [];
  String _termino = '';
  bool _soloActivas = true;
  int? _idEstructura;
  FiltrosPersona _filtros = const FiltrosPersona();
  int _pagina = 0;
  bool _hayMas = false;
  bool _cargando = false;
  bool _cargandoMas = false;
  bool _busco = false;
  String? _errorMessage;

  /// Caché de fotos por persona: `null` = el detalle no tiene foto.
  final Map<String, String?> _fotos = {};
  final Set<String> _fotosEnCurso = {};
  bool _destruido = false;

  List<Persona> get personas => List.unmodifiable(_personas);
  String get termino => _termino;
  bool get soloActivas => _soloActivas;
  int? get idEstructura => _idEstructura;
  FiltrosPersona get filtros => _filtros;
  bool get cargando => _cargando;
  bool get cargandoMas => _cargandoMas;
  bool get hayMas => _hayMas;
  bool get busco => _busco;
  String? get errorMessage => _errorMessage;
  bool get vacio =>
      _busco && !_cargando && _personas.isEmpty && _errorMessage == null;

  /// Busca personas por nombre, apellidos, CI o solapín.
  Future<void> buscar(
    String termino, {
    bool? soloActivas,
    int? idEstructura,
  }) async {
    _termino = termino.trim();
    _soloActivas = soloActivas ?? _soloActivas;
    _idEstructura = idEstructura;
    _pagina = 0;
    _hayMas = false;
    _personas.clear();
    _errorMessage = null;
    _busco = true;
    _cargando = true;
    notifyListeners();

    await _cargarPagina(1);

    _cargando = false;
    notifyListeners();
  }

  /// Aplica filtros avanzados y repite la búsqueda actual.
  Future<void> aplicarFiltros({
    int? idEstructura,
    bool? soloActivas,
  }) async {
    _idEstructura = idEstructura;
    _soloActivas = soloActivas ?? _soloActivas;
    if (!_busco) {
      notifyListeners();
      return;
    }
    await buscar(
      _termino,
      soloActivas: _soloActivas,
      idEstructura: _idEstructura,
    );
  }

  /// Carga los catálogos de filtros una sola vez.
  Future<void> cargarFiltros() async {
    if (_filtros.estructuras.isNotEmpty) return;
    try {
      _filtros = await _servicio.filtros();
      notifyListeners();
    } on ApiException {
      // Los filtros son opcionales.
    }
  }

  Future<void> cargarMas() async {
    if (_cargando || _cargandoMas || !_hayMas) return;
    _cargandoMas = true;
    notifyListeners();

    await _cargarPagina(_pagina + 1);

    _cargandoMas = false;
    notifyListeners();
  }

  /// Limpia los resultados (al cerrar el modal de búsqueda).
  void limpiar() {
    _personas.clear();
    _termino = '';
    _pagina = 0;
    _hayMas = false;
    _busco = false;
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> _cargarPagina(int pagina) async {
    try {
      final respuesta = await _servicio.buscar(
        search: _termino,
        page: pagina,
        pageSize: tamanoPagina,
        idEstructura: _idEstructura,
        soloActivas: _soloActivas,
      );
      _pagina = pagina;
      _hayMas = respuesta.hayMas;
      _personas.addAll(respuesta.results);
      _errorMessage = null;
      // El listado no trae fotos (lazy loading del backend): se piden aparte.
      unawaited(_cargarFotos(respuesta.results));
    } on ApiException catch (error) {
      _errorMessage = error.mensaje;
      _hayMas = false;
    } catch (_) {
      _errorMessage = 'No se pudo buscar personas. Intente nuevamente.';
      _hayMas = false;
    }
  }

  /// Completa en segundo plano las fotos que el listado no incluye.
  ///
  /// El backend devuelve `foto_base64` como `NULL` en `/api/personas/` y la
  /// foto real solo está en el detalle. Se piden en lotes pequeños para no
  /// saturar el servidor y se notifica a la UI a medida que llegan.
  Future<void> _cargarFotos(Iterable<Persona> personas) async {
    if (_destruido) return;
    final pendientes = <String>[];
    var aplicadas = false;
    for (final persona in personas) {
      final id = persona.idPersona;
      if (persona.fotoBase64 != null) continue;

      if (_fotos.containsKey(id)) {
        final cacheada = _fotos[id];
        if (cacheada != null) {
          _aplicarFoto(id, cacheada);
          aplicadas = true;
        }
        continue;
      }
      if (!persona.tieneFoto) continue;
      if (_fotosEnCurso.contains(id)) continue;
      pendientes.add(id);
    }
    if (_destruido) return;
    if (aplicadas) notifyListeners();
    if (pendientes.isEmpty) return;

    const porLote = 4;
    for (var i = 0; i < pendientes.length; i += porLote) {
      if (_destruido) return;
      final lote = pendientes.sublist(i, min(i + porLote, pendientes.length));
      await Future.wait(lote.map(_cargarFoto));
      if (_destruido) return;
      notifyListeners();
    }
  }

  Future<void> _cargarFoto(String id) async {
    _fotosEnCurso.add(id);
    try {
      final foto = await _servicio.foto(id);
      _fotos[id] = foto;
      if (foto == null) return;
      _aplicarFoto(id, foto);
    } catch (_) {
      // La foto es complementaria: si falla se mantienen las iniciales y se
      // reintenta en la próxima búsqueda (no se guarda en la caché).
    } finally {
      _fotosEnCurso.remove(id);
    }
  }

  void _aplicarFoto(String id, String foto) {
    final indice = _personas.indexWhere((p) => p.idPersona == id);
    if (indice >= 0) {
      _personas[indice] = _personas[indice].copyWith(fotoBase64: foto);
    }
  }

  /// Busca directivos (rol 21) de un área específica para notificaciones.
  Future<List<Persona>> buscarDirectivosPorArea(int idEstructura) async {
    try {
      final respuesta = await _servicio.buscar(
        search: '',
        page: 1,
        pageSize: 100,
        idEstructura: idEstructura,
        soloActivas: true,
      );
      return respuesta.results
          .where((p) => p.idRolUniversitario == 21)
          .toList();
    } catch (_) {
      return [];
    }
  }

  @override
  void dispose() {
    _destruido = true;
    super.dispose();
  }
}
