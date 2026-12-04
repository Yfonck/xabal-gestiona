import 'package:flutter_test/flutter_test.dart';
import 'package:xabal_gestiona/models/paginated_response.dart';
import 'package:xabal_gestiona/models/persona.dart';
import 'package:xabal_gestiona/providers/persona_provider.dart';

import '../helpers/fake_persona_service.dart';

Persona _persona(String id, {bool tieneFoto = true, String? foto}) {
  return Persona(
    idPersona: id,
    nombreCompleto: 'Persona $id',
    tieneFoto: tieneFoto,
    fotoBase64: foto,
  );
}

PaginatedResponse<Persona> _pagina(List<Persona> personas) {
  return PaginatedResponse<Persona>(
    results: personas,
    count: personas.length,
  );
}

/// Deja correr los microtasks de la carga de fotos en segundo plano.
Future<void> _esperarFotos() =>
    Future<void>.delayed(const Duration(milliseconds: 5));

void main() {
  group('PersonaProvider fotos', () {
    test('completa las fotos desde el detalle del listado', () async {
      final servicio = FakePersonaService(
        paginas: {
          1: _pagina([_persona('1'), _persona('2')]),
        },
        fotos: {'1': 'AAA', '2': 'BBB'},
      );
      final provider = PersonaProvider(servicio: servicio);

      await provider.buscar('');
      await _esperarFotos();

      expect(provider.personas.map((p) => p.fotoBase64), ['AAA', 'BBB']);
      expect(servicio.fotosPedidas, ['1', '2']);
      provider.dispose();
    });

    test('no pide foto cuando la persona no tiene', () async {
      final servicio = FakePersonaService(
        paginas: {
          1: _pagina([
            _persona('1', tieneFoto: false),
            _persona('2'),
          ]),
        },
        fotos: {'2': 'BBB'},
      );
      final provider = PersonaProvider(servicio: servicio);

      await provider.buscar('');
      await _esperarFotos();

      expect(servicio.fotosPedidas, ['2']);
      expect(provider.personas.first.fotoBase64, isNull);
      expect(provider.personas.last.fotoBase64, 'BBB');
      provider.dispose();
    });

    test('reutiliza la foto cacheada sin repetir la petición', () async {
      final servicio = FakePersonaService(
        paginas: {
          1: _pagina([_persona('1')]),
        },
        fotos: {'1': 'AAA'},
      );
      final provider = PersonaProvider(servicio: servicio);

      await provider.buscar('');
      await _esperarFotos();
      await provider.buscar('');
      await _esperarFotos();

      expect(servicio.fotosPedidas, ['1']);
      expect(provider.personas.single.fotoBase64, 'AAA');
      provider.dispose();
    });

    test('mantiene las iniciales si la foto falla', () async {
      final servicio = FakePersonaService(
        paginas: {
          1: _pagina([_persona('1')]),
        },
        errorFotos: true,
      );
      final provider = PersonaProvider(servicio: servicio);

      await provider.buscar('');
      await _esperarFotos();

      expect(provider.personas.single.fotoBase64, isNull);
      expect(provider.errorMessage, isNull);
      provider.dispose();
    });

    test('no pide fotos de personas que ya traen la foto', () async {
      final servicio = FakePersonaService(
        paginas: {
          1: _pagina([_persona('1', foto: 'YA_VIENE')]),
        },
        fotos: {'1': 'AAA'},
      );
      final provider = PersonaProvider(servicio: servicio);

      await provider.buscar('');
      await _esperarFotos();

      expect(servicio.fotosPedidas, isEmpty);
      expect(provider.personas.single.fotoBase64, 'YA_VIENE');
      provider.dispose();
    });
  });
}
