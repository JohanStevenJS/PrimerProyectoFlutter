import 'package:flutter_application_1/core/json.dart';
import 'package:flutter_application_1/features/membresias/domain/estado_membresia.dart';
import 'package:flutter_application_1/features/membresias/domain/plan.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'membresia.freezed.dart';

@freezed
abstract class Membresia with _$Membresia {
  const factory Membresia({
    required String id,
    required String miembroId,
    required String miembroNombre,
    required Plan plan,
    required EstadoMembresia estado,
  }) = _Membresia;

  const Membresia._();

  factory Membresia.fromJson(Map<String, dynamic> json) {
    return Membresia(
      id: leerTexto(json, 'id'),
      miembroId: leerTexto(json, 'miembroId'),
      miembroNombre: leerTexto(json, 'miembroNombre'),
      plan: Plan.fromJson(leerMapa(json, 'plan')),
      estado: EstadoMembresia.fromJson(leerMapa(json, 'estado')),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'miembroId': miembroId,
    'miembroNombre': miembroNombre,
    'plan': plan.toJson(),
    'estado': estado.toJson(),
  };

  bool get permiteAcceso => estado.permiteAcceso;

  int diasParaVencer(DateTime ahora) {
    final vencimiento = switch (estado) {
      Activa(:final fechaVencimiento) => fechaVencimiento,
      Vencida(:final fechaVencimiento) => fechaVencimiento,
    };

    return vencimiento.difference(ahora).inDays;
  }
}
