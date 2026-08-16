import 'package:flutter_application_1/core/json.dart';
import 'package:flutter_application_1/features/membresias/domain/estado_membresia.dart';
import 'package:flutter_application_1/features/membresias/domain/plan.dart';

class Membresia {
  const Membresia({
    required this.id,
    required this.miembroId,
    required this.miembroNombre,
    required this.plan,
    required this.estado,
  });

  final String id;
  final String miembroId;
  final String miembroNombre;
  final Plan plan;
  final EstadoMembresia estado;

  factory Membresia.fromJson(Map<String, dynamic> json) => Membresia(
    id: leerTexto(json, 'id'),
    miembroId: leerTexto(json, 'miembroId'),
    miembroNombre: leerTexto(json, 'miembroNombre'),
    plan: Plan.fromJson(leerMapa(json, 'plan')),
    estado: EstadoMembresia.fromJson(leerMapa(json, 'estado')),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'miembroId': miembroId,
    'miembroNombre': miembroNombre,
    'plan': plan.toJson(),
    'estado': estado.toJson(),
  };

  Membresia copyWith({
    String? miembroNombre,
    Plan? plan,
    EstadoMembresia? estado,
  }) => Membresia(
    id: id, // la identidad NO se copia con cambios
    miembroId: miembroId, // tampoco la referencia al miembro
    miembroNombre: miembroNombre ?? this.miembroNombre,
    plan: plan ?? this.plan,
    estado: estado ?? this.estado,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Membresia &&
          other.id == id &&
          other.miembroId == miembroId &&
          other.miembroNombre == miembroNombre &&
          other.plan == plan &&
          other.estado == estado;

  @override
  int get hashCode => Object.hash(id, miembroId, miembroNombre, plan, estado);

  @override
  String toString() => 'Membresia($id, $miembroNombre, ${estado.etiqueta})';

  bool get permiteAcceso => estado.permiteAcceso;

  /// Días que faltan para vencer. Negativo si ya venció.
  ///
  /// El reloj entra como parámetro, no se lee dentro: con DateTime.now()
  /// adentro, esta regla no se podría probar sin depender del día en que
  /// se corra la prueba.
  int diasParaVencer(DateTime ahora) {
    final vencimiento = switch (estado) {
      Activa(:final fechaVencimiento) => fechaVencimiento,
      Vencida(:final fechaVencimiento) => fechaVencimiento,
    };
    return vencimiento.difference(ahora).inDays;
  }
}
