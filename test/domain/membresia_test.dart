import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/core/json.dart';
import 'package:flutter_application_1/features/membresias/domain/estado_membresia.dart';
import 'package:flutter_application_1/features/membresias/domain/membresia.dart';
import 'package:flutter_application_1/features/membresias/domain/plan.dart';

Membresia ejemplo({EstadoMembresia? estado, Plan? plan}) => Membresia(
  id: 'mem-001',
  miembroId: 'mie-045',
  miembroNombre: 'Carlos Daza',
  plan: plan ?? const Plan(nombre: 'Mensual Full', precio: 80000),
  estado:
      estado ??
      Activa(
        fechaPago: DateTime.utc(2026, 8, 1, 14),
        fechaVencimiento: DateTime.utc(2026, 9, 1, 14),
      ),
);

void main() {
  group('serialización', () {
    test('una membresía sobrevive la ida y vuelta a JSON sin perder nada', () {
      final original = ejemplo();

      final texto = jsonEncode(original.toJson());
      final vuelta = Membresia.fromJson(
        jsonDecode(texto) as Map<String, dynamic>,
      );

      expect(vuelta, equals(original));
    });

    test('una membresía sin el campo miembroNombre dice QUÉ campo falló', () {
      final json = ejemplo().toJson()..remove('miembroNombre');

      expect(
        () => Membresia.fromJson(json),
        throwsA(
          isA<CampoInvalido>().having((e) => e.campo, 'campo', 'miembroNombre'),
        ),
      );
    });

    test('un estado con un tipo desconocido se rechaza', () {
      final json = ejemplo().toJson();
      (json['estado'] as Map<String, dynamic>)['tipo'] = 'congelada';

      expect(() => Membresia.fromJson(json), throwsA(isA<CampoInvalido>()));
    });

    group('igualdad', () {
      test('dos membresías con los mismos datos son iguales', () {
        expect(ejemplo(), equals(ejemplo()));
      });

      test('dos membresías con los mismos datos comparten hashCode', () {
        expect(ejemplo().hashCode, equals(ejemplo().hashCode));
        expect({ejemplo(), ejemplo()}.length, 1);
      });

      test('dos membresías con planes distintos NO son iguales', () {
        expect(
          ejemplo(plan: const Plan(nombre: 'Mensual Full', precio: 80000)),
          isNot(
            equals(
              ejemplo(
                plan: const Plan(nombre: 'Mensual Basico', precio: 50000),
              ),
            ),
          ),
        );
      });

      test('copyWith cambia solo lo que se le pasa', () {
        final original = ejemplo();
        final copia = original.copyWith(miembroNombre: 'Otro Nombre');

        expect(copia.miembroNombre, 'Otro Nombre');
        expect(copia.id, original.id);
        expect(copia.miembroId, original.miembroId);
        expect(copia.plan, original.plan);
      });

      group('reglas de negocio', () {
        test('una membresía activa permite el acceso', () {
          expect(ejemplo().permiteAcceso, isTrue);
        });

        test('una membresía vencida NO permite el acceso', () {
          expect(
            ejemplo(
              estado: Vencida(fechaVencimiento: DateTime.utc(2026, 7, 15)),
            ).permiteAcceso,
            isFalse,
          );
        });

        test('a 12 días de vencer, diasParaVencer da un número positivo', () {
          final ahora = DateTime.utc(2026, 8, 20);
          expect(ejemplo().diasParaVencer(ahora), 12);
        });

        test('una membresía vencida da días negativos', () {
          final vencida = ejemplo(
            estado: Vencida(fechaVencimiento: DateTime.utc(2026, 7, 15)),
          );
          final ahora = DateTime.utc(2026, 8, 20);
          expect(vencida.diasParaVencer(ahora), lessThan(0));
        });
      });
    });
  });
}
