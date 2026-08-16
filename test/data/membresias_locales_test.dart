import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_application_1/core/json.dart';
import 'package:flutter_application_1/features/membresias/data/membresias_locales.dart';

const _json = '''
[
  {
    "id": "mem-001",
    "miembroId": "mie-045",
    "miembroNombre": "Carlos Daza",
    "plan": { "nombre": "Mensual Full", "precio": 80000 },
    "estado": { "tipo": "activa", "fechaPago": "2026-08-01T14:00:00Z", "fechaVencimiento": "2026-09-01T14:00:00Z" }
  }
]
''';

void main() {
  test('lee la lista completa del archivo', () async {
    final repo = MembresiasLocales(lector: (_) async => _json);
    expect((await repo.obtenerTodas()).length, 1);
  });

  test('busca por id y devuelve null cuando no está', () async {
    final repo = MembresiasLocales(lector: (_) async => _json);

    expect((await repo.obtenerPorId('mem-001'))?.miembroNombre, 'Carlos Daza');
    expect(await repo.obtenerPorId('no-existe'), isNull);
  });

  test('un archivo que no es una lista se rechaza', () async {
    final repo = MembresiasLocales(lector: (_) async => '{"a": 1}');
    expect(repo.obtenerTodas(), throwsA(isA<CampoInvalido>()));
  });

  test(
    'el asset declarado en pubspec existe y el modelo lo entiende',
    () async {
      // Esta SÍ toca el bundle real: es la única que caza "olvidé el pubspec".
      TestWidgetsFlutterBinding.ensureInitialized();

      final repo = MembresiasLocales(lector: rootBundle.loadString);
      expect((await repo.obtenerTodas()).length, greaterThanOrEqualTo(3));
    },
  );
}
