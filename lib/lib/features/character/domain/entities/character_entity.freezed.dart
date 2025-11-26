// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CharacterEntity {

 int get id; String get name; String get image; String get status; String get species; String get type; String get gender; String get created;
/// Create a copy of CharacterEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterEntityCopyWith<CharacterEntity> get copyWith => _$CharacterEntityCopyWithImpl<CharacterEntity>(this as CharacterEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.image, image) || other.image == image)&&(identical(other.status, status) || other.status == status)&&(identical(other.species, species) || other.species == species)&&(identical(other.type, type) || other.type == type)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.created, created) || other.created == created));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,image,status,species,type,gender,created);

@override
String toString() {
  return 'CharacterEntity(id: $id, name: $name, image: $image, status: $status, species: $species, type: $type, gender: $gender, created: $created)';
}


}

/// @nodoc
abstract mixin class $CharacterEntityCopyWith<$Res>  {
  factory $CharacterEntityCopyWith(CharacterEntity value, $Res Function(CharacterEntity) _then) = _$CharacterEntityCopyWithImpl;
@useResult
$Res call({
 int id, String name, String image, String status, String species, String type, String gender, String created
});




}
/// @nodoc
class _$CharacterEntityCopyWithImpl<$Res>
    implements $CharacterEntityCopyWith<$Res> {
  _$CharacterEntityCopyWithImpl(this._self, this._then);

  final CharacterEntity _self;
  final $Res Function(CharacterEntity) _then;

/// Create a copy of CharacterEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? image = null,Object? status = null,Object? species = null,Object? type = null,Object? gender = null,Object? created = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,species: null == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,created: null == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CharacterEntity].
extension CharacterEntityPatterns on CharacterEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharacterEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharacterEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharacterEntity value)  $default,){
final _that = this;
switch (_that) {
case _CharacterEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharacterEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CharacterEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String image,  String status,  String species,  String type,  String gender,  String created)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CharacterEntity() when $default != null:
return $default(_that.id,_that.name,_that.image,_that.status,_that.species,_that.type,_that.gender,_that.created);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String image,  String status,  String species,  String type,  String gender,  String created)  $default,) {final _that = this;
switch (_that) {
case _CharacterEntity():
return $default(_that.id,_that.name,_that.image,_that.status,_that.species,_that.type,_that.gender,_that.created);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String image,  String status,  String species,  String type,  String gender,  String created)?  $default,) {final _that = this;
switch (_that) {
case _CharacterEntity() when $default != null:
return $default(_that.id,_that.name,_that.image,_that.status,_that.species,_that.type,_that.gender,_that.created);case _:
  return null;

}
}

}

/// @nodoc


class _CharacterEntity implements CharacterEntity {
  const _CharacterEntity({required this.id, required this.name, required this.image, required this.status, required this.species, required this.type, required this.gender, required this.created});
  

@override final  int id;
@override final  String name;
@override final  String image;
@override final  String status;
@override final  String species;
@override final  String type;
@override final  String gender;
@override final  String created;

/// Create a copy of CharacterEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharacterEntityCopyWith<_CharacterEntity> get copyWith => __$CharacterEntityCopyWithImpl<_CharacterEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharacterEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.image, image) || other.image == image)&&(identical(other.status, status) || other.status == status)&&(identical(other.species, species) || other.species == species)&&(identical(other.type, type) || other.type == type)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.created, created) || other.created == created));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,image,status,species,type,gender,created);

@override
String toString() {
  return 'CharacterEntity(id: $id, name: $name, image: $image, status: $status, species: $species, type: $type, gender: $gender, created: $created)';
}


}

/// @nodoc
abstract mixin class _$CharacterEntityCopyWith<$Res> implements $CharacterEntityCopyWith<$Res> {
  factory _$CharacterEntityCopyWith(_CharacterEntity value, $Res Function(_CharacterEntity) _then) = __$CharacterEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String image, String status, String species, String type, String gender, String created
});




}
/// @nodoc
class __$CharacterEntityCopyWithImpl<$Res>
    implements _$CharacterEntityCopyWith<$Res> {
  __$CharacterEntityCopyWithImpl(this._self, this._then);

  final _CharacterEntity _self;
  final $Res Function(_CharacterEntity) _then;

/// Create a copy of CharacterEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? image = null,Object? status = null,Object? species = null,Object? type = null,Object? gender = null,Object? created = null,}) {
  return _then(_CharacterEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,species: null == species ? _self.species : species // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,created: null == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
