import 'package:flutter_application_1/core/json.dart';

sealed class EstadoMembresia {
  const EstadoMembresia();

  factory EstadoMembresia.fromJson(Map<String, dynamic> json) {
    final tipo = leerTexto(json, 'tipo');
    return switch (tipo) {
      'activa' => Activa(
        fechaPago: leerFecha(json, 'fechaPago'),
        fechaVencimiento: leerFecha(json, 'fechaVencimiento'),
      ),
      'vencida' => Vencida(
        fechaVencimiento: leerFecha(json, 'fechaVencimiento'),
      ),
      _ => throw CampoInvalido('estado.tipo', 'no es un estado conocido', tipo),
    };
  }

  Map<String, dynamic> toJson() => switch (this) {
    Activa(:final fechaPago, :final fechaVencimiento) => {
      'tipo': 'activa',
      'fechaPago': fechaPago.toIso8601String(),
      'fechaVencimiento': fechaVencimiento.toIso8601String(),
    },
    Vencida(:final fechaVencimiento) => {
      'tipo': 'vencida',
      'fechaVencimiento': fechaVencimiento.toIso8601String(),
    },
  };

  /// Regla de negocio, no de interfaz: ¿puede el miembro entrar hoy?
  bool get permiteAcceso => switch (this) {
    Activa() => true,
    Vencida() => false,
  };

  /// Texto simple para mostrar en pantalla.
  String get etiqueta => switch (this) {
    Activa() => 'Activa',
    Vencida() => 'Vencida',
  };
}

final class Activa extends EstadoMembresia {
  const Activa({required this.fechaPago, required this.fechaVencimiento});

  final DateTime fechaPago;
  final DateTime fechaVencimiento;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Activa &&
          other.fechaPago == fechaPago &&
          other.fechaVencimiento == fechaVencimiento;

  @override
  int get hashCode => Object.hash(fechaPago, fechaVencimiento);

  @override
  String toString() => 'Activa($fechaPago, $fechaVencimiento)';
}

final class Vencida extends EstadoMembresia {
  const Vencida({required this.fechaVencimiento});

  final DateTime fechaVencimiento;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Vencida && other.fechaVencimiento == fechaVencimiento;

  @override
  int get hashCode => fechaVencimiento.hashCode;

  @override
  String toString() => 'Vencida($fechaVencimiento)';
}
