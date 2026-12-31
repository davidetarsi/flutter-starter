// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'theme_preference.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ThemePreference {

 ThemeMode get mode; bool get isSaving;
/// Create a copy of ThemePreference
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ThemePreferenceCopyWith<ThemePreference> get copyWith => _$ThemePreferenceCopyWithImpl<ThemePreference>(this as ThemePreference, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ThemePreference&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving));
}


@override
int get hashCode => Object.hash(runtimeType,mode,isSaving);

@override
String toString() {
  return 'ThemePreference(mode: $mode, isSaving: $isSaving)';
}


}

/// @nodoc
abstract mixin class $ThemePreferenceCopyWith<$Res>  {
  factory $ThemePreferenceCopyWith(ThemePreference value, $Res Function(ThemePreference) _then) = _$ThemePreferenceCopyWithImpl;
@useResult
$Res call({
 ThemeMode mode, bool isSaving
});




}
/// @nodoc
class _$ThemePreferenceCopyWithImpl<$Res>
    implements $ThemePreferenceCopyWith<$Res> {
  _$ThemePreferenceCopyWithImpl(this._self, this._then);

  final ThemePreference _self;
  final $Res Function(ThemePreference) _then;

/// Create a copy of ThemePreference
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? isSaving = null,}) {
  return _then(_self.copyWith(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as ThemeMode,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ThemePreference].
extension ThemePreferencePatterns on ThemePreference {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ThemePreference value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ThemePreference() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ThemePreference value)  $default,){
final _that = this;
switch (_that) {
case _ThemePreference():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ThemePreference value)?  $default,){
final _that = this;
switch (_that) {
case _ThemePreference() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ThemeMode mode,  bool isSaving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ThemePreference() when $default != null:
return $default(_that.mode,_that.isSaving);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ThemeMode mode,  bool isSaving)  $default,) {final _that = this;
switch (_that) {
case _ThemePreference():
return $default(_that.mode,_that.isSaving);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ThemeMode mode,  bool isSaving)?  $default,) {final _that = this;
switch (_that) {
case _ThemePreference() when $default != null:
return $default(_that.mode,_that.isSaving);case _:
  return null;

}
}

}

/// @nodoc


class _ThemePreference implements ThemePreference {
  const _ThemePreference({required this.mode, this.isSaving = false});
  

@override final  ThemeMode mode;
@override@JsonKey() final  bool isSaving;

/// Create a copy of ThemePreference
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ThemePreferenceCopyWith<_ThemePreference> get copyWith => __$ThemePreferenceCopyWithImpl<_ThemePreference>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ThemePreference&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving));
}


@override
int get hashCode => Object.hash(runtimeType,mode,isSaving);

@override
String toString() {
  return 'ThemePreference(mode: $mode, isSaving: $isSaving)';
}


}

/// @nodoc
abstract mixin class _$ThemePreferenceCopyWith<$Res> implements $ThemePreferenceCopyWith<$Res> {
  factory _$ThemePreferenceCopyWith(_ThemePreference value, $Res Function(_ThemePreference) _then) = __$ThemePreferenceCopyWithImpl;
@override @useResult
$Res call({
 ThemeMode mode, bool isSaving
});




}
/// @nodoc
class __$ThemePreferenceCopyWithImpl<$Res>
    implements _$ThemePreferenceCopyWith<$Res> {
  __$ThemePreferenceCopyWithImpl(this._self, this._then);

  final _ThemePreference _self;
  final $Res Function(_ThemePreference) _then;

/// Create a copy of ThemePreference
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? isSaving = null,}) {
  return _then(_ThemePreference(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as ThemeMode,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
