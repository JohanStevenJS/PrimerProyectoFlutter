import 'package:flutter_application_1/core/json.dart';

class Plan {
  const Plan({required this.nombre, required this.precio});

  final String nombre;
  final double precio;

  //de json a objeto plan
  factory Plan.fromJson(Map<String, dynamic> json) => Plan(
    nombre: leerTexto(json, 'nombre'),
    precio: leerDecimal(json, 'precio'),
  );

  //de objeto plan a json
  Map<String, dynamic> toJson() => {'nombre': nombre, 'precio': precio};

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Plan && other.nombre == nombre && other.precio == precio;

  @override
  int get hashCode => Object.hash(nombre, precio);

  @override
  String toString() => 'Plan($nombre, \$$precio)';
}
