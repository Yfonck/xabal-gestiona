import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/api_error.dart';
import '../models/usuario.dart';
import '../services/auth_service.dart';

/// Estado de autenticación de la aplicación.
enum EstadoAuth { inicializando, noAutenticado, autenticado }

/// Provider de sesión: login, restauración, logout y usuario actual.
class AuthProvider extends ChangeNotifier {
  AuthProvider({AuthService? servicio}) : _servicio = servicio ?? AuthService() {
    _servicio.apiClient.onSesionExpirada = _alExpirarSesion;
    _iniciarTemporizadorInactividad();
  }

  final AuthService _servicio;

  EstadoAuth _estado = EstadoAuth.inicializando;
  Usuario? _usuario;
  bool _cargando = false;
  String? _errorMessage;

  /// Se activa cuando el backend invalidó la sesión (sesión única).
  bool _sesionExpirada = false;

  /// Temporizador de inactividad (10 minutos).
  Timer? _temporizadorInactividad;
  static const Duration _duracionInactividad = Duration(minutes: 10);

  EstadoAuth get estado => _estado;
  Usuario? get usuario => _usuario;
  bool get cargando => _cargando;
  bool get autenticado => _estado == EstadoAuth.autenticado;
  String? get errorMessage => _errorMessage;
  bool get sesionExpirada => _sesionExpirada;

  /// Intenta recuperar la sesión guardada al arrancar la app.
  Future<void> restaurarSesion() async {
    _estado = EstadoAuth.inicializando;
    _cargando = true;
    notifyListeners();

    final usuario = await _servicio.restaurarSesion();
    _usuario = usuario;
    _estado = usuario == null ? EstadoAuth.noAutenticado : EstadoAuth.autenticado;
    _cargando = false;
    notifyListeners();

    if (_estado == EstadoAuth.autenticado) {
      _reiniciarTemporizadorInactividad();
    }
  }

  /// Inicia sesión. Devuelve `true` si el backend aceptó las credenciales.
  Future<bool> iniciarSesion({
    required String usuario,
    required String contrasena,
  }) async {
    if (_cargando) return false;

    _cargando = true;
    _errorMessage = null;
    _sesionExpirada = false;
    notifyListeners();

    try {
      final sesion = await _servicio.iniciarSesion(
        usuario: usuario,
        contrasena: contrasena,
      );
      _usuario = sesion.usuario;
      _estado = EstadoAuth.autenticado;
      _reiniciarTemporizadorInactividad();
      return true;
    } on ApiException catch (error) {
      _estado = EstadoAuth.noAutenticado;
      _errorMessage = _mensajeDeLogin(error);
      return false;
    } catch (_) {
      _estado = EstadoAuth.noAutenticado;
      _errorMessage = 'Ocurrió un error inesperado. Intente nuevamente.';
      return false;
    } finally {
      _cargando = false;
      notifyListeners();
    }
  }

  /// Cierra la sesión local y notifica al backend.
  Future<void> cerrarSesion() => _cerrarSesionLocal();

  /// Aplica el cierre de sesión local (inmediato) y luego avisa al backend.
  ///
  /// [motivo] se usa para los cierres automáticos, de modo que el mensaje ya
  /// esté disponible cuando la UI vuelva al login.
  Future<void> _cerrarSesionLocal({String? motivo}) async {
    _temporizadorInactividad?.cancel();

    // La sesión local se cierra de inmediato para que la UI reaccione aunque
    // el backend tarde o no esté disponible (los timeouts son de 60 s). El
    // servicio limpia el almacenamiento antes de llamar al backend, así que
    // los tokens dejan de usarse en el acto.
    _usuario = null;
    _estado = EstadoAuth.noAutenticado;
    _errorMessage = motivo;
    _sesionExpirada = motivo != null;
    _cargando = false;
    notifyListeners();

    await _servicio.cerrarSesion();
  }

  /// Refresca los datos del usuario (por ejemplo tras cambiar la foto).
  Future<void> actualizarPerfil() async {
    if (!autenticado) return;
    try {
      _usuario = await _servicio.obtenerPerfil();
      _reiniciarTemporizadorInactividad();
      notifyListeners();
    } on ApiException {
      // Si el error es de sesión, el ApiClient ya disparó onSesionExpirada.
    }
  }

  void limpiarError() {
    if (_errorMessage == null) return;
    _errorMessage = null;
    notifyListeners();
  }

  /// Marca como leída la notificación de sesión expirada.
  void reconocerSesionExpirada() {
    _sesionExpirada = false;
    notifyListeners();
  }

  /// Reinicia el temporizador de inactividad. Debe llamarse en cada interacción
  /// del usuario (toques, teclado, etc.).
  void _reiniciarTemporizadorInactividad() {
    _temporizadorInactividad?.cancel();
    _temporizadorInactividad = Timer(
      _duracionInactividad,
      _cerrarSesionPorInactividad,
    );
  }

  /// Inicia el temporizador al crear el proveedor.
  void _iniciarTemporizadorInactividad() {
    _reiniciarTemporizadorInactividad();
  }

  /// Cierra la sesión por inactividad y notifica con un mensaje.
  Future<void> _cerrarSesionPorInactividad() async {
    await _cerrarSesionLocal(motivo: 'Sesión cerrada por inactividad.');
  }

  /// Notifica una interacción del usuario para reiniciar el temporizador.
  void notificarInteraccion() {
    if (_estado == EstadoAuth.autenticado) {
      _reiniciarTemporizadorInactividad();
    }
  }

  void _alExpirarSesion() {
    if (_estado == EstadoAuth.noAutenticado) return;
    _usuario = null;
    _estado = EstadoAuth.noAutenticado;
    _sesionExpirada = true;
    _errorMessage = null;
    notifyListeners();
  }

  String _mensajeDeLogin(ApiException error) {
    if (error.esRateLimited) {
      final segundos = error.retryAfterSeconds;
      return segundos == null
          ? 'Demasiados intentos. Espere un momento antes de reintentar.'
          : 'Demasiados intentos. Espere $segundos segundos antes de reintentar.';
    }
    if (error.esNoAutorizado) {
      return 'Usuario o contraseña incorrectos. Intente nuevamente.';
    }
    if (error.esSinConexion) {
      return error.mensaje;
    }
    return error.mensaje;
  }

  @override
  void dispose() {
    _temporizadorInactividad?.cancel();
    _servicio.apiClient.onSesionExpirada = null;
    super.dispose();
  }
}
