// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Plan _$PlanFromJson(Map<String, dynamic> json) => _Plan(
  nombre: json['nombre'] as String,
  precio: (json['precio'] as num).toDouble(),
);

Map<String, dynamic> _$PlanToJson(_Plan instance) => <String, dynamic>{
  'nombre': instance.nombre,
  'precio': instance.precio,
};
