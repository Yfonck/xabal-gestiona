import 'package:xabal_gestiona/models/paginated_response.dart';
import 'package:xabal_gestiona/models/persona.dart';
import 'package:xabal_gestiona/services/persona_service.dart';

/// Doble de prueba de [PersonaService] que no realiza peticiones HTTP.
class FakePersonaService extends PersonaService {
  FakePersonaService({
    this.paginas = const {},
    this.fotos = const {},
    this.errorFotos = false,
  });

  /// Respuestas por número de página.
  final Map<int, PaginatedResponse<Persona>> paginas;

  /// Foto devuelta por el detalle para cada id de persona.
  final Map<String, String?> fotos;

  /// Si es `true`, el detalle de la foto lanza un error.
  final bool errorFotos;

  final List<String> fotosPedidas = [];
  final List<int> paginasPedidas = [];

  @override
  Future<PaginatedResponse<Persona>> buscar({
    String? search,
    int page = 1,
    int pageSize = 20,
    int? idEstructura,
    bool? soloActivas,
  }) async {
    paginasPedidas.add(page);
    return paginas[page] ??
        const PaginatedResponse<Persona>(results: [], count: 0);
  }

  @override
  Future<String?> foto(String id) async {
    fotosPedidas.add(id);
    if (errorFotos) throw StateError('Detalle sin foto');
    return fotos[id];
  }
}
