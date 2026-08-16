// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'membresia.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Membresia {

 String get id; String get miembroId; String get miembroNombre; Plan get plan; EstadoMembresia get estado;
/// Create a copy of Membresia
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MembresiaCopyWith<Membresia> get copyWith => _$MembresiaCopyWithImpl<Membresia>(this as Membresia, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Membresia&&(identical(other.id, id) || other.id == id)&&(identical(other.miembroId, miembroId) || other.miembroId == miembroId)&&(identical(other.miembroNombre, miembroNombre) || other.miembroNombre == miembroNombre)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.estado, estado) || other.estado == estado));
}


@override
int get hashCode => Object.hash(runtimeType,id,miembroId,miembroNombre,plan,estado);

@override
String toString() {
  return 'Membresia(id: $id, miembroId: $miembroId, miembroNombre: $miembroNombre, plan: $plan, estado: $estado)';
}


}

/// @nodoc
abstract mixin class $MembresiaCopyWith<$Res>  {
  factory $MembresiaCopyWith(Membresia value, $Res Function(Membresia) _then) = _$MembresiaCopyWithImpl;
@useResult
$Res call({
 String id, String miembroId, String miembroNombre, Plan plan, EstadoMembresia estado
});


$PlanCopyWith<$Res> get plan;

}
/// @nodoc
class _$MembresiaCopyWithImpl<$Res>
    implements $MembresiaCopyWith<$Res> {
  _$MembresiaCopyWithImpl(this._self, this._then);

  final Membresia _self;
  final $Res Function(Membresia) _then;

/// Create a copy of Membresia
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? miembroId = null,Object? miembroNombre = null,Object? plan = null,Object? estado = null,}) {
  return _then(Membresia(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,miembroId: null == miembroId ? _self.miembroId : miembroId // ignore: cast_nullable_to_non_nullable
as String,miembroNombre: null == miembroNombre ? _self.miembroNombre : miembroNombre // ignore: cast_nullable_to_non_nullable
as String,plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as Plan,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as EstadoMembresia,
  ));
}
/// Create a copy of Membresia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlanCopyWith<$Res> get plan {
  
  return $PlanCopyWith<$Res>(_self.plan, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}


/// Adds pattern-matching-related methods to [Membresia].
extension MembresiaPatterns on Membresia {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Membresia value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Membresia() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Membresia value)  $default,){
final _that = this;
switch (_that) {
case _Membresia():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Membresia value)?  $default,){
final _that = this;
switch (_that) {
case _Membresia() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String miembroId,  String miembroNombre,  Plan plan,  EstadoMembresia estado)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Membresia() when $default != null:
return $default(_that.id,_that.miembroId,_that.miembroNombre,_that.plan,_that.estado);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String miembroId,  String miembroNombre,  Plan plan,  EstadoMembresia estado)  $default,) {final _that = this;
switch (_that) {
case _Membresia():
return $default(_that.id,_that.miembroId,_that.miembroNombre,_that.plan,_that.estado);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String miembroId,  String miembroNombre,  Plan plan,  EstadoMembresia estado)?  $default,) {final _that = this;
switch (_that) {
case _Membresia() when $default != null:
return $default(_that.id,_that.miembroId,_that.miembroNombre,_that.plan,_that.estado);case _:
  return null;

}
}

}

/// @nodoc


class _Membresia extends Membresia {
  const _Membresia({required this.id, required this.miembroId, required this.miembroNombre, required this.plan, required this.estado}): super._();
  

@override final  String id;
@override final  String miembroId;
@override final  String miembroNombre;
@override final  Plan plan;
@override final  EstadoMembresia estado;

/// Create a copy of Membresia
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MembresiaCopyWith<_Membresia> get copyWith => __$MembresiaCopyWithImpl<_Membresia>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Membresia&&(identical(other.id, id) || other.id == id)&&(identical(other.miembroId, miembroId) || other.miembroId == miembroId)&&(identical(other.miembroNombre, miembroNombre) || other.miembroNombre == miembroNombre)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.estado, estado) || other.estado == estado));
}


@override
int get hashCode => Object.hash(runtimeType,id,miembroId,miembroNombre,plan,estado);

@override
String toString() {
  return 'Membresia(id: $id, miembroId: $miembroId, miembroNombre: $miembroNombre, plan: $plan, estado: $estado)';
}


}

/// @nodoc
abstract mixin class _$MembresiaCopyWith<$Res> implements $MembresiaCopyWith<$Res> {
  factory _$MembresiaCopyWith(_Membresia value, $Res Function(_Membresia) _then) = __$MembresiaCopyWithImpl;
@override @useResult
$Res call({
 String id, String miembroId, String miembroNombre, Plan plan, EstadoMembresia estado
});


@override $PlanCopyWith<$Res> get plan;

}
/// @nodoc
class __$MembresiaCopyWithImpl<$Res>
    implements _$MembresiaCopyWith<$Res> {
  __$MembresiaCopyWithImpl(this._self, this._then);

  final _Membresia _self;
  final $Res Function(_Membresia) _then;

/// Create a copy of Membresia
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? miembroId = null,Object? miembroNombre = null,Object? plan = null,Object? estado = null,}) {
  return _then(_Membresia(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,miembroId: null == miembroId ? _self.miembroId : miembroId // ignore: cast_nullable_to_non_nullable
as String,miembroNombre: null == miembroNombre ? _self.miembroNombre : miembroNombre // ignore: cast_nullable_to_non_nullable
as String,plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as Plan,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as EstadoMembresia,
  ));
}

/// Create a copy of Membresia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlanCopyWith<$Res> get plan {
  
  return $PlanCopyWith<$Res>(_self.plan, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}

// dart format on
