// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prophets_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProphetsDto {

 int get schemaVersion; LocalizedTextDto get title; LocalizedTextDto get subtitle; List<ContentBlockDto> get introduction;/// Reading order.
 List<String> get prophetIds; LocalizedTextDto get methodology; List<String> get references; ReviewDto get review;/// The section's infographics, in the order the hub shows them.
 List<String> get visualIds;
/// Create a copy of ProphetsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProphetsDtoCopyWith<ProphetsDto> get copyWith => _$ProphetsDtoCopyWithImpl<ProphetsDto>(this as ProphetsDto, _$identity);

  /// Serializes this ProphetsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProphetsDto&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other.introduction, introduction)&&const DeepCollectionEquality().equals(other.prophetIds, prophetIds)&&(identical(other.methodology, methodology) || other.methodology == methodology)&&const DeepCollectionEquality().equals(other.references, references)&&(identical(other.review, review) || other.review == review)&&const DeepCollectionEquality().equals(other.visualIds, visualIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,schemaVersion,title,subtitle,const DeepCollectionEquality().hash(introduction),const DeepCollectionEquality().hash(prophetIds),methodology,const DeepCollectionEquality().hash(references),review,const DeepCollectionEquality().hash(visualIds));

@override
String toString() {
  return 'ProphetsDto(schemaVersion: $schemaVersion, title: $title, subtitle: $subtitle, introduction: $introduction, prophetIds: $prophetIds, methodology: $methodology, references: $references, review: $review, visualIds: $visualIds)';
}


}

/// @nodoc
abstract mixin class $ProphetsDtoCopyWith<$Res>  {
  factory $ProphetsDtoCopyWith(ProphetsDto value, $Res Function(ProphetsDto) _then) = _$ProphetsDtoCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, LocalizedTextDto title, LocalizedTextDto subtitle, List<ContentBlockDto> introduction, List<String> prophetIds, LocalizedTextDto methodology, List<String> references, ReviewDto review, List<String> visualIds
});


$LocalizedTextDtoCopyWith<$Res> get title;$LocalizedTextDtoCopyWith<$Res> get subtitle;$LocalizedTextDtoCopyWith<$Res> get methodology;$ReviewDtoCopyWith<$Res> get review;

}
/// @nodoc
class _$ProphetsDtoCopyWithImpl<$Res>
    implements $ProphetsDtoCopyWith<$Res> {
  _$ProphetsDtoCopyWithImpl(this._self, this._then);

  final ProphetsDto _self;
  final $Res Function(ProphetsDto) _then;

/// Create a copy of ProphetsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? title = null,Object? subtitle = null,Object? introduction = null,Object? prophetIds = null,Object? methodology = null,Object? references = null,Object? review = null,Object? visualIds = null,}) {
  return _then(_self.copyWith(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,introduction: null == introduction ? _self.introduction : introduction // ignore: cast_nullable_to_non_nullable
as List<ContentBlockDto>,prophetIds: null == prophetIds ? _self.prophetIds : prophetIds // ignore: cast_nullable_to_non_nullable
as List<String>,methodology: null == methodology ? _self.methodology : methodology // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,references: null == references ? _self.references : references // ignore: cast_nullable_to_non_nullable
as List<String>,review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as ReviewDto,visualIds: null == visualIds ? _self.visualIds : visualIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of ProphetsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get title {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of ProphetsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get subtitle {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.subtitle, (value) {
    return _then(_self.copyWith(subtitle: value));
  });
}/// Create a copy of ProphetsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get methodology {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.methodology, (value) {
    return _then(_self.copyWith(methodology: value));
  });
}/// Create a copy of ProphetsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewDtoCopyWith<$Res> get review {
  
  return $ReviewDtoCopyWith<$Res>(_self.review, (value) {
    return _then(_self.copyWith(review: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProphetsDto].
extension ProphetsDtoPatterns on ProphetsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProphetsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProphetsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProphetsDto value)  $default,){
final _that = this;
switch (_that) {
case _ProphetsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProphetsDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProphetsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  LocalizedTextDto title,  LocalizedTextDto subtitle,  List<ContentBlockDto> introduction,  List<String> prophetIds,  LocalizedTextDto methodology,  List<String> references,  ReviewDto review,  List<String> visualIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProphetsDto() when $default != null:
return $default(_that.schemaVersion,_that.title,_that.subtitle,_that.introduction,_that.prophetIds,_that.methodology,_that.references,_that.review,_that.visualIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  LocalizedTextDto title,  LocalizedTextDto subtitle,  List<ContentBlockDto> introduction,  List<String> prophetIds,  LocalizedTextDto methodology,  List<String> references,  ReviewDto review,  List<String> visualIds)  $default,) {final _that = this;
switch (_that) {
case _ProphetsDto():
return $default(_that.schemaVersion,_that.title,_that.subtitle,_that.introduction,_that.prophetIds,_that.methodology,_that.references,_that.review,_that.visualIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  LocalizedTextDto title,  LocalizedTextDto subtitle,  List<ContentBlockDto> introduction,  List<String> prophetIds,  LocalizedTextDto methodology,  List<String> references,  ReviewDto review,  List<String> visualIds)?  $default,) {final _that = this;
switch (_that) {
case _ProphetsDto() when $default != null:
return $default(_that.schemaVersion,_that.title,_that.subtitle,_that.introduction,_that.prophetIds,_that.methodology,_that.references,_that.review,_that.visualIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProphetsDto implements ProphetsDto {
  const _ProphetsDto({required this.schemaVersion, required this.title, required this.subtitle, required final  List<ContentBlockDto> introduction, required final  List<String> prophetIds, required this.methodology, required final  List<String> references, required this.review, final  List<String> visualIds = const <String>[]}): _introduction = introduction,_prophetIds = prophetIds,_references = references,_visualIds = visualIds;
  factory _ProphetsDto.fromJson(Map<String, dynamic> json) => _$ProphetsDtoFromJson(json);

@override final  int schemaVersion;
@override final  LocalizedTextDto title;
@override final  LocalizedTextDto subtitle;
 final  List<ContentBlockDto> _introduction;
@override List<ContentBlockDto> get introduction {
  if (_introduction is EqualUnmodifiableListView) return _introduction;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_introduction);
}

/// Reading order.
 final  List<String> _prophetIds;
/// Reading order.
@override List<String> get prophetIds {
  if (_prophetIds is EqualUnmodifiableListView) return _prophetIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_prophetIds);
}

@override final  LocalizedTextDto methodology;
 final  List<String> _references;
@override List<String> get references {
  if (_references is EqualUnmodifiableListView) return _references;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_references);
}

@override final  ReviewDto review;
/// The section's infographics, in the order the hub shows them.
 final  List<String> _visualIds;
/// The section's infographics, in the order the hub shows them.
@override@JsonKey() List<String> get visualIds {
  if (_visualIds is EqualUnmodifiableListView) return _visualIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_visualIds);
}


/// Create a copy of ProphetsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProphetsDtoCopyWith<_ProphetsDto> get copyWith => __$ProphetsDtoCopyWithImpl<_ProphetsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProphetsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProphetsDto&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other._introduction, _introduction)&&const DeepCollectionEquality().equals(other._prophetIds, _prophetIds)&&(identical(other.methodology, methodology) || other.methodology == methodology)&&const DeepCollectionEquality().equals(other._references, _references)&&(identical(other.review, review) || other.review == review)&&const DeepCollectionEquality().equals(other._visualIds, _visualIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,schemaVersion,title,subtitle,const DeepCollectionEquality().hash(_introduction),const DeepCollectionEquality().hash(_prophetIds),methodology,const DeepCollectionEquality().hash(_references),review,const DeepCollectionEquality().hash(_visualIds));

@override
String toString() {
  return 'ProphetsDto(schemaVersion: $schemaVersion, title: $title, subtitle: $subtitle, introduction: $introduction, prophetIds: $prophetIds, methodology: $methodology, references: $references, review: $review, visualIds: $visualIds)';
}


}

/// @nodoc
abstract mixin class _$ProphetsDtoCopyWith<$Res> implements $ProphetsDtoCopyWith<$Res> {
  factory _$ProphetsDtoCopyWith(_ProphetsDto value, $Res Function(_ProphetsDto) _then) = __$ProphetsDtoCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, LocalizedTextDto title, LocalizedTextDto subtitle, List<ContentBlockDto> introduction, List<String> prophetIds, LocalizedTextDto methodology, List<String> references, ReviewDto review, List<String> visualIds
});


@override $LocalizedTextDtoCopyWith<$Res> get title;@override $LocalizedTextDtoCopyWith<$Res> get subtitle;@override $LocalizedTextDtoCopyWith<$Res> get methodology;@override $ReviewDtoCopyWith<$Res> get review;

}
/// @nodoc
class __$ProphetsDtoCopyWithImpl<$Res>
    implements _$ProphetsDtoCopyWith<$Res> {
  __$ProphetsDtoCopyWithImpl(this._self, this._then);

  final _ProphetsDto _self;
  final $Res Function(_ProphetsDto) _then;

/// Create a copy of ProphetsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? title = null,Object? subtitle = null,Object? introduction = null,Object? prophetIds = null,Object? methodology = null,Object? references = null,Object? review = null,Object? visualIds = null,}) {
  return _then(_ProphetsDto(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,introduction: null == introduction ? _self._introduction : introduction // ignore: cast_nullable_to_non_nullable
as List<ContentBlockDto>,prophetIds: null == prophetIds ? _self._prophetIds : prophetIds // ignore: cast_nullable_to_non_nullable
as List<String>,methodology: null == methodology ? _self.methodology : methodology // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,references: null == references ? _self._references : references // ignore: cast_nullable_to_non_nullable
as List<String>,review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as ReviewDto,visualIds: null == visualIds ? _self._visualIds : visualIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of ProphetsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get title {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of ProphetsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get subtitle {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.subtitle, (value) {
    return _then(_self.copyWith(subtitle: value));
  });
}/// Create a copy of ProphetsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get methodology {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.methodology, (value) {
    return _then(_self.copyWith(methodology: value));
  });
}/// Create a copy of ProphetsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewDtoCopyWith<$Res> get review {
  
  return $ReviewDtoCopyWith<$Res>(_self.review, (value) {
    return _then(_self.copyWith(review: value));
  });
}
}


/// @nodoc
mixin _$ProphetSectionDto {

 String get id; LocalizedTextDto get title; List<ContentBlockDto> get blocks;
/// Create a copy of ProphetSectionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProphetSectionDtoCopyWith<ProphetSectionDto> get copyWith => _$ProphetSectionDtoCopyWithImpl<ProphetSectionDto>(this as ProphetSectionDto, _$identity);

  /// Serializes this ProphetSectionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProphetSectionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.blocks, blocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(blocks));

@override
String toString() {
  return 'ProphetSectionDto(id: $id, title: $title, blocks: $blocks)';
}


}

/// @nodoc
abstract mixin class $ProphetSectionDtoCopyWith<$Res>  {
  factory $ProphetSectionDtoCopyWith(ProphetSectionDto value, $Res Function(ProphetSectionDto) _then) = _$ProphetSectionDtoCopyWithImpl;
@useResult
$Res call({
 String id, LocalizedTextDto title, List<ContentBlockDto> blocks
});


$LocalizedTextDtoCopyWith<$Res> get title;

}
/// @nodoc
class _$ProphetSectionDtoCopyWithImpl<$Res>
    implements $ProphetSectionDtoCopyWith<$Res> {
  _$ProphetSectionDtoCopyWithImpl(this._self, this._then);

  final ProphetSectionDto _self;
  final $Res Function(ProphetSectionDto) _then;

/// Create a copy of ProphetSectionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? blocks = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,blocks: null == blocks ? _self.blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<ContentBlockDto>,
  ));
}
/// Create a copy of ProphetSectionDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get title {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProphetSectionDto].
extension ProphetSectionDtoPatterns on ProphetSectionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProphetSectionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProphetSectionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProphetSectionDto value)  $default,){
final _that = this;
switch (_that) {
case _ProphetSectionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProphetSectionDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProphetSectionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  LocalizedTextDto title,  List<ContentBlockDto> blocks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProphetSectionDto() when $default != null:
return $default(_that.id,_that.title,_that.blocks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  LocalizedTextDto title,  List<ContentBlockDto> blocks)  $default,) {final _that = this;
switch (_that) {
case _ProphetSectionDto():
return $default(_that.id,_that.title,_that.blocks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  LocalizedTextDto title,  List<ContentBlockDto> blocks)?  $default,) {final _that = this;
switch (_that) {
case _ProphetSectionDto() when $default != null:
return $default(_that.id,_that.title,_that.blocks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProphetSectionDto implements ProphetSectionDto {
  const _ProphetSectionDto({required this.id, required this.title, required final  List<ContentBlockDto> blocks}): _blocks = blocks;
  factory _ProphetSectionDto.fromJson(Map<String, dynamic> json) => _$ProphetSectionDtoFromJson(json);

@override final  String id;
@override final  LocalizedTextDto title;
 final  List<ContentBlockDto> _blocks;
@override List<ContentBlockDto> get blocks {
  if (_blocks is EqualUnmodifiableListView) return _blocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blocks);
}


/// Create a copy of ProphetSectionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProphetSectionDtoCopyWith<_ProphetSectionDto> get copyWith => __$ProphetSectionDtoCopyWithImpl<_ProphetSectionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProphetSectionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProphetSectionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._blocks, _blocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(_blocks));

@override
String toString() {
  return 'ProphetSectionDto(id: $id, title: $title, blocks: $blocks)';
}


}

/// @nodoc
abstract mixin class _$ProphetSectionDtoCopyWith<$Res> implements $ProphetSectionDtoCopyWith<$Res> {
  factory _$ProphetSectionDtoCopyWith(_ProphetSectionDto value, $Res Function(_ProphetSectionDto) _then) = __$ProphetSectionDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, LocalizedTextDto title, List<ContentBlockDto> blocks
});


@override $LocalizedTextDtoCopyWith<$Res> get title;

}
/// @nodoc
class __$ProphetSectionDtoCopyWithImpl<$Res>
    implements _$ProphetSectionDtoCopyWith<$Res> {
  __$ProphetSectionDtoCopyWithImpl(this._self, this._then);

  final _ProphetSectionDto _self;
  final $Res Function(_ProphetSectionDto) _then;

/// Create a copy of ProphetSectionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? blocks = null,}) {
  return _then(_ProphetSectionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,blocks: null == blocks ? _self._blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<ContentBlockDto>,
  ));
}

/// Create a copy of ProphetSectionDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get title {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}
}


/// @nodoc
mixin _$ProphetDto {

 int get schemaVersion; String get id;/// The name alone; the app adds «عليه السلام».
 LocalizedTextDto get name; LocalizedTextDto get summary; List<String> get references; List<ProphetSectionDto> get sections; ReviewDto get review;/// A title the Qur'an or the Sunnah gives him (خليل الله، كليم الله).
 LocalizedTextDto? get epithet;/// The people he was sent to, when the Qur'an names them.
 LocalizedTextDto? get sentTo;/// Surahs that tell his story, in mushaf order.
 List<int> get surahs; List<String> get placeIds; List<String> get visualIds;/// «في سطور»: three to five sentences in plain words, each drawn from
/// cited paragraphs of one section, with their citations. They hold no
/// verbatim Qur'an, so the voice may read them.
 List<OverviewFactDto> get overview;
/// Create a copy of ProphetDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProphetDtoCopyWith<ProphetDto> get copyWith => _$ProphetDtoCopyWithImpl<ProphetDto>(this as ProphetDto, _$identity);

  /// Serializes this ProphetDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProphetDto&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.references, references)&&const DeepCollectionEquality().equals(other.sections, sections)&&(identical(other.review, review) || other.review == review)&&(identical(other.epithet, epithet) || other.epithet == epithet)&&(identical(other.sentTo, sentTo) || other.sentTo == sentTo)&&const DeepCollectionEquality().equals(other.surahs, surahs)&&const DeepCollectionEquality().equals(other.placeIds, placeIds)&&const DeepCollectionEquality().equals(other.visualIds, visualIds)&&const DeepCollectionEquality().equals(other.overview, overview));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,schemaVersion,id,name,summary,const DeepCollectionEquality().hash(references),const DeepCollectionEquality().hash(sections),review,epithet,sentTo,const DeepCollectionEquality().hash(surahs),const DeepCollectionEquality().hash(placeIds),const DeepCollectionEquality().hash(visualIds),const DeepCollectionEquality().hash(overview));

@override
String toString() {
  return 'ProphetDto(schemaVersion: $schemaVersion, id: $id, name: $name, summary: $summary, references: $references, sections: $sections, review: $review, epithet: $epithet, sentTo: $sentTo, surahs: $surahs, placeIds: $placeIds, visualIds: $visualIds, overview: $overview)';
}


}

/// @nodoc
abstract mixin class $ProphetDtoCopyWith<$Res>  {
  factory $ProphetDtoCopyWith(ProphetDto value, $Res Function(ProphetDto) _then) = _$ProphetDtoCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, String id, LocalizedTextDto name, LocalizedTextDto summary, List<String> references, List<ProphetSectionDto> sections, ReviewDto review, LocalizedTextDto? epithet, LocalizedTextDto? sentTo, List<int> surahs, List<String> placeIds, List<String> visualIds, List<OverviewFactDto> overview
});


$LocalizedTextDtoCopyWith<$Res> get name;$LocalizedTextDtoCopyWith<$Res> get summary;$ReviewDtoCopyWith<$Res> get review;$LocalizedTextDtoCopyWith<$Res>? get epithet;$LocalizedTextDtoCopyWith<$Res>? get sentTo;

}
/// @nodoc
class _$ProphetDtoCopyWithImpl<$Res>
    implements $ProphetDtoCopyWith<$Res> {
  _$ProphetDtoCopyWithImpl(this._self, this._then);

  final ProphetDto _self;
  final $Res Function(ProphetDto) _then;

/// Create a copy of ProphetDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? id = null,Object? name = null,Object? summary = null,Object? references = null,Object? sections = null,Object? review = null,Object? epithet = freezed,Object? sentTo = freezed,Object? surahs = null,Object? placeIds = null,Object? visualIds = null,Object? overview = null,}) {
  return _then(_self.copyWith(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,references: null == references ? _self.references : references // ignore: cast_nullable_to_non_nullable
as List<String>,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<ProphetSectionDto>,review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as ReviewDto,epithet: freezed == epithet ? _self.epithet : epithet // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto?,sentTo: freezed == sentTo ? _self.sentTo : sentTo // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto?,surahs: null == surahs ? _self.surahs : surahs // ignore: cast_nullable_to_non_nullable
as List<int>,placeIds: null == placeIds ? _self.placeIds : placeIds // ignore: cast_nullable_to_non_nullable
as List<String>,visualIds: null == visualIds ? _self.visualIds : visualIds // ignore: cast_nullable_to_non_nullable
as List<String>,overview: null == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as List<OverviewFactDto>,
  ));
}
/// Create a copy of ProphetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get name {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of ProphetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get summary {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of ProphetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewDtoCopyWith<$Res> get review {
  
  return $ReviewDtoCopyWith<$Res>(_self.review, (value) {
    return _then(_self.copyWith(review: value));
  });
}/// Create a copy of ProphetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res>? get epithet {
    if (_self.epithet == null) {
    return null;
  }

  return $LocalizedTextDtoCopyWith<$Res>(_self.epithet!, (value) {
    return _then(_self.copyWith(epithet: value));
  });
}/// Create a copy of ProphetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res>? get sentTo {
    if (_self.sentTo == null) {
    return null;
  }

  return $LocalizedTextDtoCopyWith<$Res>(_self.sentTo!, (value) {
    return _then(_self.copyWith(sentTo: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProphetDto].
extension ProphetDtoPatterns on ProphetDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProphetDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProphetDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProphetDto value)  $default,){
final _that = this;
switch (_that) {
case _ProphetDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProphetDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProphetDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  String id,  LocalizedTextDto name,  LocalizedTextDto summary,  List<String> references,  List<ProphetSectionDto> sections,  ReviewDto review,  LocalizedTextDto? epithet,  LocalizedTextDto? sentTo,  List<int> surahs,  List<String> placeIds,  List<String> visualIds,  List<OverviewFactDto> overview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProphetDto() when $default != null:
return $default(_that.schemaVersion,_that.id,_that.name,_that.summary,_that.references,_that.sections,_that.review,_that.epithet,_that.sentTo,_that.surahs,_that.placeIds,_that.visualIds,_that.overview);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  String id,  LocalizedTextDto name,  LocalizedTextDto summary,  List<String> references,  List<ProphetSectionDto> sections,  ReviewDto review,  LocalizedTextDto? epithet,  LocalizedTextDto? sentTo,  List<int> surahs,  List<String> placeIds,  List<String> visualIds,  List<OverviewFactDto> overview)  $default,) {final _that = this;
switch (_that) {
case _ProphetDto():
return $default(_that.schemaVersion,_that.id,_that.name,_that.summary,_that.references,_that.sections,_that.review,_that.epithet,_that.sentTo,_that.surahs,_that.placeIds,_that.visualIds,_that.overview);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  String id,  LocalizedTextDto name,  LocalizedTextDto summary,  List<String> references,  List<ProphetSectionDto> sections,  ReviewDto review,  LocalizedTextDto? epithet,  LocalizedTextDto? sentTo,  List<int> surahs,  List<String> placeIds,  List<String> visualIds,  List<OverviewFactDto> overview)?  $default,) {final _that = this;
switch (_that) {
case _ProphetDto() when $default != null:
return $default(_that.schemaVersion,_that.id,_that.name,_that.summary,_that.references,_that.sections,_that.review,_that.epithet,_that.sentTo,_that.surahs,_that.placeIds,_that.visualIds,_that.overview);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProphetDto implements ProphetDto {
  const _ProphetDto({required this.schemaVersion, required this.id, required this.name, required this.summary, required final  List<String> references, required final  List<ProphetSectionDto> sections, required this.review, this.epithet, this.sentTo, final  List<int> surahs = const <int>[], final  List<String> placeIds = const <String>[], final  List<String> visualIds = const <String>[], final  List<OverviewFactDto> overview = const <OverviewFactDto>[]}): _references = references,_sections = sections,_surahs = surahs,_placeIds = placeIds,_visualIds = visualIds,_overview = overview;
  factory _ProphetDto.fromJson(Map<String, dynamic> json) => _$ProphetDtoFromJson(json);

@override final  int schemaVersion;
@override final  String id;
/// The name alone; the app adds «عليه السلام».
@override final  LocalizedTextDto name;
@override final  LocalizedTextDto summary;
 final  List<String> _references;
@override List<String> get references {
  if (_references is EqualUnmodifiableListView) return _references;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_references);
}

 final  List<ProphetSectionDto> _sections;
@override List<ProphetSectionDto> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}

@override final  ReviewDto review;
/// A title the Qur'an or the Sunnah gives him (خليل الله، كليم الله).
@override final  LocalizedTextDto? epithet;
/// The people he was sent to, when the Qur'an names them.
@override final  LocalizedTextDto? sentTo;
/// Surahs that tell his story, in mushaf order.
 final  List<int> _surahs;
/// Surahs that tell his story, in mushaf order.
@override@JsonKey() List<int> get surahs {
  if (_surahs is EqualUnmodifiableListView) return _surahs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_surahs);
}

 final  List<String> _placeIds;
@override@JsonKey() List<String> get placeIds {
  if (_placeIds is EqualUnmodifiableListView) return _placeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_placeIds);
}

 final  List<String> _visualIds;
@override@JsonKey() List<String> get visualIds {
  if (_visualIds is EqualUnmodifiableListView) return _visualIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_visualIds);
}

/// «في سطور»: three to five sentences in plain words, each drawn from
/// cited paragraphs of one section, with their citations. They hold no
/// verbatim Qur'an, so the voice may read them.
 final  List<OverviewFactDto> _overview;
/// «في سطور»: three to five sentences in plain words, each drawn from
/// cited paragraphs of one section, with their citations. They hold no
/// verbatim Qur'an, so the voice may read them.
@override@JsonKey() List<OverviewFactDto> get overview {
  if (_overview is EqualUnmodifiableListView) return _overview;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_overview);
}


/// Create a copy of ProphetDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProphetDtoCopyWith<_ProphetDto> get copyWith => __$ProphetDtoCopyWithImpl<_ProphetDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProphetDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProphetDto&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other._references, _references)&&const DeepCollectionEquality().equals(other._sections, _sections)&&(identical(other.review, review) || other.review == review)&&(identical(other.epithet, epithet) || other.epithet == epithet)&&(identical(other.sentTo, sentTo) || other.sentTo == sentTo)&&const DeepCollectionEquality().equals(other._surahs, _surahs)&&const DeepCollectionEquality().equals(other._placeIds, _placeIds)&&const DeepCollectionEquality().equals(other._visualIds, _visualIds)&&const DeepCollectionEquality().equals(other._overview, _overview));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,schemaVersion,id,name,summary,const DeepCollectionEquality().hash(_references),const DeepCollectionEquality().hash(_sections),review,epithet,sentTo,const DeepCollectionEquality().hash(_surahs),const DeepCollectionEquality().hash(_placeIds),const DeepCollectionEquality().hash(_visualIds),const DeepCollectionEquality().hash(_overview));

@override
String toString() {
  return 'ProphetDto(schemaVersion: $schemaVersion, id: $id, name: $name, summary: $summary, references: $references, sections: $sections, review: $review, epithet: $epithet, sentTo: $sentTo, surahs: $surahs, placeIds: $placeIds, visualIds: $visualIds, overview: $overview)';
}


}

/// @nodoc
abstract mixin class _$ProphetDtoCopyWith<$Res> implements $ProphetDtoCopyWith<$Res> {
  factory _$ProphetDtoCopyWith(_ProphetDto value, $Res Function(_ProphetDto) _then) = __$ProphetDtoCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, String id, LocalizedTextDto name, LocalizedTextDto summary, List<String> references, List<ProphetSectionDto> sections, ReviewDto review, LocalizedTextDto? epithet, LocalizedTextDto? sentTo, List<int> surahs, List<String> placeIds, List<String> visualIds, List<OverviewFactDto> overview
});


@override $LocalizedTextDtoCopyWith<$Res> get name;@override $LocalizedTextDtoCopyWith<$Res> get summary;@override $ReviewDtoCopyWith<$Res> get review;@override $LocalizedTextDtoCopyWith<$Res>? get epithet;@override $LocalizedTextDtoCopyWith<$Res>? get sentTo;

}
/// @nodoc
class __$ProphetDtoCopyWithImpl<$Res>
    implements _$ProphetDtoCopyWith<$Res> {
  __$ProphetDtoCopyWithImpl(this._self, this._then);

  final _ProphetDto _self;
  final $Res Function(_ProphetDto) _then;

/// Create a copy of ProphetDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? id = null,Object? name = null,Object? summary = null,Object? references = null,Object? sections = null,Object? review = null,Object? epithet = freezed,Object? sentTo = freezed,Object? surahs = null,Object? placeIds = null,Object? visualIds = null,Object? overview = null,}) {
  return _then(_ProphetDto(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,references: null == references ? _self._references : references // ignore: cast_nullable_to_non_nullable
as List<String>,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<ProphetSectionDto>,review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as ReviewDto,epithet: freezed == epithet ? _self.epithet : epithet // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto?,sentTo: freezed == sentTo ? _self.sentTo : sentTo // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto?,surahs: null == surahs ? _self._surahs : surahs // ignore: cast_nullable_to_non_nullable
as List<int>,placeIds: null == placeIds ? _self._placeIds : placeIds // ignore: cast_nullable_to_non_nullable
as List<String>,visualIds: null == visualIds ? _self._visualIds : visualIds // ignore: cast_nullable_to_non_nullable
as List<String>,overview: null == overview ? _self._overview : overview // ignore: cast_nullable_to_non_nullable
as List<OverviewFactDto>,
  ));
}

/// Create a copy of ProphetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get name {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of ProphetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get summary {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of ProphetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewDtoCopyWith<$Res> get review {
  
  return $ReviewDtoCopyWith<$Res>(_self.review, (value) {
    return _then(_self.copyWith(review: value));
  });
}/// Create a copy of ProphetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res>? get epithet {
    if (_self.epithet == null) {
    return null;
  }

  return $LocalizedTextDtoCopyWith<$Res>(_self.epithet!, (value) {
    return _then(_self.copyWith(epithet: value));
  });
}/// Create a copy of ProphetDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res>? get sentTo {
    if (_self.sentTo == null) {
    return null;
  }

  return $LocalizedTextDtoCopyWith<$Res>(_self.sentTo!, (value) {
    return _then(_self.copyWith(sentTo: value));
  });
}
}


/// @nodoc
mixin _$ProphetSummaryDto {

 String get id; LocalizedTextDto get name; LocalizedTextDto get summary; ReviewDto get review; int get sectionCount;/// Words of readable prose, for an estimated reading time.
 int get wordCount; LocalizedTextDto? get epithet; LocalizedTextDto? get sentTo;
/// Create a copy of ProphetSummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProphetSummaryDtoCopyWith<ProphetSummaryDto> get copyWith => _$ProphetSummaryDtoCopyWithImpl<ProphetSummaryDto>(this as ProphetSummaryDto, _$identity);

  /// Serializes this ProphetSummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProphetSummaryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.review, review) || other.review == review)&&(identical(other.sectionCount, sectionCount) || other.sectionCount == sectionCount)&&(identical(other.wordCount, wordCount) || other.wordCount == wordCount)&&(identical(other.epithet, epithet) || other.epithet == epithet)&&(identical(other.sentTo, sentTo) || other.sentTo == sentTo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,summary,review,sectionCount,wordCount,epithet,sentTo);

@override
String toString() {
  return 'ProphetSummaryDto(id: $id, name: $name, summary: $summary, review: $review, sectionCount: $sectionCount, wordCount: $wordCount, epithet: $epithet, sentTo: $sentTo)';
}


}

/// @nodoc
abstract mixin class $ProphetSummaryDtoCopyWith<$Res>  {
  factory $ProphetSummaryDtoCopyWith(ProphetSummaryDto value, $Res Function(ProphetSummaryDto) _then) = _$ProphetSummaryDtoCopyWithImpl;
@useResult
$Res call({
 String id, LocalizedTextDto name, LocalizedTextDto summary, ReviewDto review, int sectionCount, int wordCount, LocalizedTextDto? epithet, LocalizedTextDto? sentTo
});


$LocalizedTextDtoCopyWith<$Res> get name;$LocalizedTextDtoCopyWith<$Res> get summary;$ReviewDtoCopyWith<$Res> get review;$LocalizedTextDtoCopyWith<$Res>? get epithet;$LocalizedTextDtoCopyWith<$Res>? get sentTo;

}
/// @nodoc
class _$ProphetSummaryDtoCopyWithImpl<$Res>
    implements $ProphetSummaryDtoCopyWith<$Res> {
  _$ProphetSummaryDtoCopyWithImpl(this._self, this._then);

  final ProphetSummaryDto _self;
  final $Res Function(ProphetSummaryDto) _then;

/// Create a copy of ProphetSummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? summary = null,Object? review = null,Object? sectionCount = null,Object? wordCount = null,Object? epithet = freezed,Object? sentTo = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as ReviewDto,sectionCount: null == sectionCount ? _self.sectionCount : sectionCount // ignore: cast_nullable_to_non_nullable
as int,wordCount: null == wordCount ? _self.wordCount : wordCount // ignore: cast_nullable_to_non_nullable
as int,epithet: freezed == epithet ? _self.epithet : epithet // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto?,sentTo: freezed == sentTo ? _self.sentTo : sentTo // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto?,
  ));
}
/// Create a copy of ProphetSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get name {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of ProphetSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get summary {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of ProphetSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewDtoCopyWith<$Res> get review {
  
  return $ReviewDtoCopyWith<$Res>(_self.review, (value) {
    return _then(_self.copyWith(review: value));
  });
}/// Create a copy of ProphetSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res>? get epithet {
    if (_self.epithet == null) {
    return null;
  }

  return $LocalizedTextDtoCopyWith<$Res>(_self.epithet!, (value) {
    return _then(_self.copyWith(epithet: value));
  });
}/// Create a copy of ProphetSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res>? get sentTo {
    if (_self.sentTo == null) {
    return null;
  }

  return $LocalizedTextDtoCopyWith<$Res>(_self.sentTo!, (value) {
    return _then(_self.copyWith(sentTo: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProphetSummaryDto].
extension ProphetSummaryDtoPatterns on ProphetSummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProphetSummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProphetSummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProphetSummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _ProphetSummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProphetSummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProphetSummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  LocalizedTextDto name,  LocalizedTextDto summary,  ReviewDto review,  int sectionCount,  int wordCount,  LocalizedTextDto? epithet,  LocalizedTextDto? sentTo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProphetSummaryDto() when $default != null:
return $default(_that.id,_that.name,_that.summary,_that.review,_that.sectionCount,_that.wordCount,_that.epithet,_that.sentTo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  LocalizedTextDto name,  LocalizedTextDto summary,  ReviewDto review,  int sectionCount,  int wordCount,  LocalizedTextDto? epithet,  LocalizedTextDto? sentTo)  $default,) {final _that = this;
switch (_that) {
case _ProphetSummaryDto():
return $default(_that.id,_that.name,_that.summary,_that.review,_that.sectionCount,_that.wordCount,_that.epithet,_that.sentTo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  LocalizedTextDto name,  LocalizedTextDto summary,  ReviewDto review,  int sectionCount,  int wordCount,  LocalizedTextDto? epithet,  LocalizedTextDto? sentTo)?  $default,) {final _that = this;
switch (_that) {
case _ProphetSummaryDto() when $default != null:
return $default(_that.id,_that.name,_that.summary,_that.review,_that.sectionCount,_that.wordCount,_that.epithet,_that.sentTo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProphetSummaryDto implements ProphetSummaryDto {
  const _ProphetSummaryDto({required this.id, required this.name, required this.summary, required this.review, required this.sectionCount, required this.wordCount, this.epithet, this.sentTo});
  factory _ProphetSummaryDto.fromJson(Map<String, dynamic> json) => _$ProphetSummaryDtoFromJson(json);

@override final  String id;
@override final  LocalizedTextDto name;
@override final  LocalizedTextDto summary;
@override final  ReviewDto review;
@override final  int sectionCount;
/// Words of readable prose, for an estimated reading time.
@override final  int wordCount;
@override final  LocalizedTextDto? epithet;
@override final  LocalizedTextDto? sentTo;

/// Create a copy of ProphetSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProphetSummaryDtoCopyWith<_ProphetSummaryDto> get copyWith => __$ProphetSummaryDtoCopyWithImpl<_ProphetSummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProphetSummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProphetSummaryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.review, review) || other.review == review)&&(identical(other.sectionCount, sectionCount) || other.sectionCount == sectionCount)&&(identical(other.wordCount, wordCount) || other.wordCount == wordCount)&&(identical(other.epithet, epithet) || other.epithet == epithet)&&(identical(other.sentTo, sentTo) || other.sentTo == sentTo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,summary,review,sectionCount,wordCount,epithet,sentTo);

@override
String toString() {
  return 'ProphetSummaryDto(id: $id, name: $name, summary: $summary, review: $review, sectionCount: $sectionCount, wordCount: $wordCount, epithet: $epithet, sentTo: $sentTo)';
}


}

/// @nodoc
abstract mixin class _$ProphetSummaryDtoCopyWith<$Res> implements $ProphetSummaryDtoCopyWith<$Res> {
  factory _$ProphetSummaryDtoCopyWith(_ProphetSummaryDto value, $Res Function(_ProphetSummaryDto) _then) = __$ProphetSummaryDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, LocalizedTextDto name, LocalizedTextDto summary, ReviewDto review, int sectionCount, int wordCount, LocalizedTextDto? epithet, LocalizedTextDto? sentTo
});


@override $LocalizedTextDtoCopyWith<$Res> get name;@override $LocalizedTextDtoCopyWith<$Res> get summary;@override $ReviewDtoCopyWith<$Res> get review;@override $LocalizedTextDtoCopyWith<$Res>? get epithet;@override $LocalizedTextDtoCopyWith<$Res>? get sentTo;

}
/// @nodoc
class __$ProphetSummaryDtoCopyWithImpl<$Res>
    implements _$ProphetSummaryDtoCopyWith<$Res> {
  __$ProphetSummaryDtoCopyWithImpl(this._self, this._then);

  final _ProphetSummaryDto _self;
  final $Res Function(_ProphetSummaryDto) _then;

/// Create a copy of ProphetSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? summary = null,Object? review = null,Object? sectionCount = null,Object? wordCount = null,Object? epithet = freezed,Object? sentTo = freezed,}) {
  return _then(_ProphetSummaryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto,review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as ReviewDto,sectionCount: null == sectionCount ? _self.sectionCount : sectionCount // ignore: cast_nullable_to_non_nullable
as int,wordCount: null == wordCount ? _self.wordCount : wordCount // ignore: cast_nullable_to_non_nullable
as int,epithet: freezed == epithet ? _self.epithet : epithet // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto?,sentTo: freezed == sentTo ? _self.sentTo : sentTo // ignore: cast_nullable_to_non_nullable
as LocalizedTextDto?,
  ));
}

/// Create a copy of ProphetSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get name {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of ProphetSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res> get summary {
  
  return $LocalizedTextDtoCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of ProphetSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewDtoCopyWith<$Res> get review {
  
  return $ReviewDtoCopyWith<$Res>(_self.review, (value) {
    return _then(_self.copyWith(review: value));
  });
}/// Create a copy of ProphetSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res>? get epithet {
    if (_self.epithet == null) {
    return null;
  }

  return $LocalizedTextDtoCopyWith<$Res>(_self.epithet!, (value) {
    return _then(_self.copyWith(epithet: value));
  });
}/// Create a copy of ProphetSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextDtoCopyWith<$Res>? get sentTo {
    if (_self.sentTo == null) {
    return null;
  }

  return $LocalizedTextDtoCopyWith<$Res>(_self.sentTo!, (value) {
    return _then(_self.copyWith(sentTo: value));
  });
}
}


/// @nodoc
mixin _$ProphetsIndexDto {

 int get schemaVersion; ProphetsDto get collection; List<ProphetSummaryDto> get prophets;
/// Create a copy of ProphetsIndexDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProphetsIndexDtoCopyWith<ProphetsIndexDto> get copyWith => _$ProphetsIndexDtoCopyWithImpl<ProphetsIndexDto>(this as ProphetsIndexDto, _$identity);

  /// Serializes this ProphetsIndexDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProphetsIndexDto&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.collection, collection) || other.collection == collection)&&const DeepCollectionEquality().equals(other.prophets, prophets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,schemaVersion,collection,const DeepCollectionEquality().hash(prophets));

@override
String toString() {
  return 'ProphetsIndexDto(schemaVersion: $schemaVersion, collection: $collection, prophets: $prophets)';
}


}

/// @nodoc
abstract mixin class $ProphetsIndexDtoCopyWith<$Res>  {
  factory $ProphetsIndexDtoCopyWith(ProphetsIndexDto value, $Res Function(ProphetsIndexDto) _then) = _$ProphetsIndexDtoCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, ProphetsDto collection, List<ProphetSummaryDto> prophets
});


$ProphetsDtoCopyWith<$Res> get collection;

}
/// @nodoc
class _$ProphetsIndexDtoCopyWithImpl<$Res>
    implements $ProphetsIndexDtoCopyWith<$Res> {
  _$ProphetsIndexDtoCopyWithImpl(this._self, this._then);

  final ProphetsIndexDto _self;
  final $Res Function(ProphetsIndexDto) _then;

/// Create a copy of ProphetsIndexDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? collection = null,Object? prophets = null,}) {
  return _then(_self.copyWith(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,collection: null == collection ? _self.collection : collection // ignore: cast_nullable_to_non_nullable
as ProphetsDto,prophets: null == prophets ? _self.prophets : prophets // ignore: cast_nullable_to_non_nullable
as List<ProphetSummaryDto>,
  ));
}
/// Create a copy of ProphetsIndexDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProphetsDtoCopyWith<$Res> get collection {
  
  return $ProphetsDtoCopyWith<$Res>(_self.collection, (value) {
    return _then(_self.copyWith(collection: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProphetsIndexDto].
extension ProphetsIndexDtoPatterns on ProphetsIndexDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProphetsIndexDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProphetsIndexDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProphetsIndexDto value)  $default,){
final _that = this;
switch (_that) {
case _ProphetsIndexDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProphetsIndexDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProphetsIndexDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  ProphetsDto collection,  List<ProphetSummaryDto> prophets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProphetsIndexDto() when $default != null:
return $default(_that.schemaVersion,_that.collection,_that.prophets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  ProphetsDto collection,  List<ProphetSummaryDto> prophets)  $default,) {final _that = this;
switch (_that) {
case _ProphetsIndexDto():
return $default(_that.schemaVersion,_that.collection,_that.prophets);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  ProphetsDto collection,  List<ProphetSummaryDto> prophets)?  $default,) {final _that = this;
switch (_that) {
case _ProphetsIndexDto() when $default != null:
return $default(_that.schemaVersion,_that.collection,_that.prophets);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProphetsIndexDto implements ProphetsIndexDto {
  const _ProphetsIndexDto({required this.schemaVersion, required this.collection, required final  List<ProphetSummaryDto> prophets}): _prophets = prophets;
  factory _ProphetsIndexDto.fromJson(Map<String, dynamic> json) => _$ProphetsIndexDtoFromJson(json);

@override final  int schemaVersion;
@override final  ProphetsDto collection;
 final  List<ProphetSummaryDto> _prophets;
@override List<ProphetSummaryDto> get prophets {
  if (_prophets is EqualUnmodifiableListView) return _prophets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_prophets);
}


/// Create a copy of ProphetsIndexDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProphetsIndexDtoCopyWith<_ProphetsIndexDto> get copyWith => __$ProphetsIndexDtoCopyWithImpl<_ProphetsIndexDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProphetsIndexDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProphetsIndexDto&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.collection, collection) || other.collection == collection)&&const DeepCollectionEquality().equals(other._prophets, _prophets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,schemaVersion,collection,const DeepCollectionEquality().hash(_prophets));

@override
String toString() {
  return 'ProphetsIndexDto(schemaVersion: $schemaVersion, collection: $collection, prophets: $prophets)';
}


}

/// @nodoc
abstract mixin class _$ProphetsIndexDtoCopyWith<$Res> implements $ProphetsIndexDtoCopyWith<$Res> {
  factory _$ProphetsIndexDtoCopyWith(_ProphetsIndexDto value, $Res Function(_ProphetsIndexDto) _then) = __$ProphetsIndexDtoCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, ProphetsDto collection, List<ProphetSummaryDto> prophets
});


@override $ProphetsDtoCopyWith<$Res> get collection;

}
/// @nodoc
class __$ProphetsIndexDtoCopyWithImpl<$Res>
    implements _$ProphetsIndexDtoCopyWith<$Res> {
  __$ProphetsIndexDtoCopyWithImpl(this._self, this._then);

  final _ProphetsIndexDto _self;
  final $Res Function(_ProphetsIndexDto) _then;

/// Create a copy of ProphetsIndexDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? collection = null,Object? prophets = null,}) {
  return _then(_ProphetsIndexDto(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,collection: null == collection ? _self.collection : collection // ignore: cast_nullable_to_non_nullable
as ProphetsDto,prophets: null == prophets ? _self._prophets : prophets // ignore: cast_nullable_to_non_nullable
as List<ProphetSummaryDto>,
  ));
}

/// Create a copy of ProphetsIndexDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProphetsDtoCopyWith<$Res> get collection {
  
  return $ProphetsDtoCopyWith<$Res>(_self.collection, (value) {
    return _then(_self.copyWith(collection: value));
  });
}
}

// dart format on
