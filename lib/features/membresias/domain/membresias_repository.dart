import 'package:flutter_application_1/features/membresias/domain/membresia.dart';

/// Lo que la aplicación necesita saber de las membresías.
///
/// `abstract interface class` = solo contrato: nadie puede heredar de aquí,
/// solo implementarlo. Es la declaración de intenciones más explícita que hay.
abstract interface class MembresiasRepository {
  Future<List<Membresia>> obtenerTodas();

  Future<Membresia?> obtenerPorId(String id);
}
