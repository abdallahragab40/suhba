// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prophets.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProphetsCollection {

 LocalizedText get title; LocalizedText get subtitle; List<ContentBlock> get introduction; List<String> get prophetIds; LocalizedText get methodology; List<String> get references; ReviewInfo get review; List<String> get visualIds;
/// Create a copy of ProphetsCollection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProphetsCollectionCopyWith<ProphetsCollection> get copyWith => _$ProphetsCollectionCopyWithImpl<ProphetsCollection>(this as ProphetsCollection, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProphetsCollection&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other.introduction, introduction)&&const DeepCollectionEquality().equals(other.prophetIds, prophetIds)&&(identical(other.methodology, methodology) || other.methodology == methodology)&&const DeepCollectionEquality().equals(other.references, references)&&(identical(other.review, review) || other.review == review)&&const DeepCollectionEquality().equals(other.visualIds, visualIds));
}


@override
int get hashCode => Object.hash(runtimeType,title,subtitle,const DeepCollectionEquality().hash(introduction),const DeepCollectionEquality().hash(prophetIds),methodology,const DeepCollectionEquality().hash(references),review,const DeepCollectionEquality().hash(visualIds));

@override
String toString() {
  return 'ProphetsCollection(title: $title, subtitle: $subtitle, introduction: $introduction, prophetIds: $prophetIds, methodology: $methodology, references: $references, review: $review, visualIds: $visualIds)';
}


}

/// @nodoc
abstract mixin class $ProphetsCollectionCopyWith<$Res>  {
  factory $ProphetsCollectionCopyWith(ProphetsCollection value, $Res Function(ProphetsCollection) _then) = _$ProphetsCollectionCopyWithImpl;
@useResult
$Res call({
 LocalizedText title, LocalizedText subtitle, List<ContentBlock> introduction, List<String> prophetIds, LocalizedText methodology, List<String> references, ReviewInfo review, List<String> visualIds
});


$LocalizedTextCopyWith<$Res> get title;$LocalizedTextCopyWith<$Res> get subtitle;$LocalizedTextCopyWith<$Res> get methodology;$ReviewInfoCopyWith<$Res> get review;

}
/// @nodoc
class _$ProphetsCollectionCopyWithImpl<$Res>
    implements $ProphetsCollectionCopyWith<$Res> {
  _$ProphetsCollectionCopyWithImpl(this._self, this._then);

  final ProphetsCollection _self;
  final $Res Function(ProphetsCollection) _then;

/// Create a copy of ProphetsCollection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? subtitle = null,Object? introduction = null,Object? prophetIds = null,Object? methodology = null,Object? references = null,Object? review = null,Object? visualIds = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as LocalizedText,introduction: null == introduction ? _self.introduction : introduction // ignore: cast_nullable_to_non_nullable
as List<ContentBlock>,prophetIds: null == prophetIds ? _self.prophetIds : prophetIds // ignore: cast_nullable_to_non_nullable
as List<String>,methodology: null == methodology ? _self.methodology : methodology // ignore: cast_nullable_to_non_nullable
as LocalizedText,references: null == references ? _self.references : references // ignore: cast_nullable_to_non_nullable
as List<String>,review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as ReviewInfo,visualIds: null == visualIds ? _self.visualIds : visualIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of ProphetsCollection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of ProphetsCollection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get subtitle {
  
  return $LocalizedTextCopyWith<$Res>(_self.subtitle, (value) {
    return _then(_self.copyWith(subtitle: value));
  });
}/// Create a copy of ProphetsCollection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get methodology {
  
  return $LocalizedTextCopyWith<$Res>(_self.methodology, (value) {
    return _then(_self.copyWith(methodology: value));
  });
}/// Create a copy of ProphetsCollection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewInfoCopyWith<$Res> get review {
  
  return $ReviewInfoCopyWith<$Res>(_self.review, (value) {
    return _then(_self.copyWith(review: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProphetsCollection].
extension ProphetsCollectionPatterns on ProphetsCollection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProphetsCollection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProphetsCollection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProphetsCollection value)  $default,){
final _that = this;
switch (_that) {
case _ProphetsCollection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProphetsCollection value)?  $default,){
final _that = this;
switch (_that) {
case _ProphetsCollection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LocalizedText title,  LocalizedText subtitle,  List<ContentBlock> introduction,  List<String> prophetIds,  LocalizedText methodology,  List<String> references,  ReviewInfo review,  List<String> visualIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProphetsCollection() when $default != null:
return $default(_that.title,_that.subtitle,_that.introduction,_that.prophetIds,_that.methodology,_that.references,_that.review,_that.visualIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LocalizedText title,  LocalizedText subtitle,  List<ContentBlock> introduction,  List<String> prophetIds,  LocalizedText methodology,  List<String> references,  ReviewInfo review,  List<String> visualIds)  $default,) {final _that = this;
switch (_that) {
case _ProphetsCollection():
return $default(_that.title,_that.subtitle,_that.introduction,_that.prophetIds,_that.methodology,_that.references,_that.review,_that.visualIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LocalizedText title,  LocalizedText subtitle,  List<ContentBlock> introduction,  List<String> prophetIds,  LocalizedText methodology,  List<String> references,  ReviewInfo review,  List<String> visualIds)?  $default,) {final _that = this;
switch (_that) {
case _ProphetsCollection() when $default != null:
return $default(_that.title,_that.subtitle,_that.introduction,_that.prophetIds,_that.methodology,_that.references,_that.review,_that.visualIds);case _:
  return null;

}
}

}

/// @nodoc


class _ProphetsCollection implements ProphetsCollection {
  const _ProphetsCollection({required this.title, required this.subtitle, required final  List<ContentBlock> introduction, required final  List<String> prophetIds, required this.methodology, required final  List<String> references, required this.review, final  List<String> visualIds = const <String>[]}): _introduction = introduction,_prophetIds = prophetIds,_references = references,_visualIds = visualIds;
  

@override final  LocalizedText title;
@override final  LocalizedText subtitle;
 final  List<ContentBlock> _introduction;
@override List<ContentBlock> get introduction {
  if (_introduction is EqualUnmodifiableListView) return _introduction;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_introduction);
}

 final  List<String> _prophetIds;
@override List<String> get prophetIds {
  if (_prophetIds is EqualUnmodifiableListView) return _prophetIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_prophetIds);
}

@override final  LocalizedText methodology;
 final  List<String> _references;
@override List<String> get references {
  if (_references is EqualUnmodifiableListView) return _references;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_references);
}

@override final  ReviewInfo review;
 final  List<String> _visualIds;
@override@JsonKey() List<String> get visualIds {
  if (_visualIds is EqualUnmodifiableListView) return _visualIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_visualIds);
}


/// Create a copy of ProphetsCollection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProphetsCollectionCopyWith<_ProphetsCollection> get copyWith => __$ProphetsCollectionCopyWithImpl<_ProphetsCollection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProphetsCollection&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other._introduction, _introduction)&&const DeepCollectionEquality().equals(other._prophetIds, _prophetIds)&&(identical(other.methodology, methodology) || other.methodology == methodology)&&const DeepCollectionEquality().equals(other._references, _references)&&(identical(other.review, review) || other.review == review)&&const DeepCollectionEquality().equals(other._visualIds, _visualIds));
}


@override
int get hashCode => Object.hash(runtimeType,title,subtitle,const DeepCollectionEquality().hash(_introduction),const DeepCollectionEquality().hash(_prophetIds),methodology,const DeepCollectionEquality().hash(_references),review,const DeepCollectionEquality().hash(_visualIds));

@override
String toString() {
  return 'ProphetsCollection(title: $title, subtitle: $subtitle, introduction: $introduction, prophetIds: $prophetIds, methodology: $methodology, references: $references, review: $review, visualIds: $visualIds)';
}


}

/// @nodoc
abstract mixin class _$ProphetsCollectionCopyWith<$Res> implements $ProphetsCollectionCopyWith<$Res> {
  factory _$ProphetsCollectionCopyWith(_ProphetsCollection value, $Res Function(_ProphetsCollection) _then) = __$ProphetsCollectionCopyWithImpl;
@override @useResult
$Res call({
 LocalizedText title, LocalizedText subtitle, List<ContentBlock> introduction, List<String> prophetIds, LocalizedText methodology, List<String> references, ReviewInfo review, List<String> visualIds
});


@override $LocalizedTextCopyWith<$Res> get title;@override $LocalizedTextCopyWith<$Res> get subtitle;@override $LocalizedTextCopyWith<$Res> get methodology;@override $ReviewInfoCopyWith<$Res> get review;

}
/// @nodoc
class __$ProphetsCollectionCopyWithImpl<$Res>
    implements _$ProphetsCollectionCopyWith<$Res> {
  __$ProphetsCollectionCopyWithImpl(this._self, this._then);

  final _ProphetsCollection _self;
  final $Res Function(_ProphetsCollection) _then;

/// Create a copy of ProphetsCollection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? subtitle = null,Object? introduction = null,Object? prophetIds = null,Object? methodology = null,Object? references = null,Object? review = null,Object? visualIds = null,}) {
  return _then(_ProphetsCollection(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as LocalizedText,introduction: null == introduction ? _self._introduction : introduction // ignore: cast_nullable_to_non_nullable
as List<ContentBlock>,prophetIds: null == prophetIds ? _self._prophetIds : prophetIds // ignore: cast_nullable_to_non_nullable
as List<String>,methodology: null == methodology ? _self.methodology : methodology // ignore: cast_nullable_to_non_nullable
as LocalizedText,references: null == references ? _self._references : references // ignore: cast_nullable_to_non_nullable
as List<String>,review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as ReviewInfo,visualIds: null == visualIds ? _self._visualIds : visualIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of ProphetsCollection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of ProphetsCollection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get subtitle {
  
  return $LocalizedTextCopyWith<$Res>(_self.subtitle, (value) {
    return _then(_self.copyWith(subtitle: value));
  });
}/// Create a copy of ProphetsCollection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get methodology {
  
  return $LocalizedTextCopyWith<$Res>(_self.methodology, (value) {
    return _then(_self.copyWith(methodology: value));
  });
}/// Create a copy of ProphetsCollection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewInfoCopyWith<$Res> get review {
  
  return $ReviewInfoCopyWith<$Res>(_self.review, (value) {
    return _then(_self.copyWith(review: value));
  });
}
}

/// @nodoc
mixin _$ProphetSummary {

 String get id;/// 1-based position in the reading order.
 int get number; LocalizedText get name; LocalizedText get summary; ReviewInfo get review; int get sectionCount; int get wordCount; LocalizedText? get epithet; LocalizedText? get sentTo;
/// Create a copy of ProphetSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProphetSummaryCopyWith<ProphetSummary> get copyWith => _$ProphetSummaryCopyWithImpl<ProphetSummary>(this as ProphetSummary, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProphetSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.name, name) || other.name == name)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.review, review) || other.review == review)&&(identical(other.sectionCount, sectionCount) || other.sectionCount == sectionCount)&&(identical(other.wordCount, wordCount) || other.wordCount == wordCount)&&(identical(other.epithet, epithet) || other.epithet == epithet)&&(identical(other.sentTo, sentTo) || other.sentTo == sentTo));
}


@override
int get hashCode => Object.hash(runtimeType,id,number,name,summary,review,sectionCount,wordCount,epithet,sentTo);

@override
String toString() {
  return 'ProphetSummary(id: $id, number: $number, name: $name, summary: $summary, review: $review, sectionCount: $sectionCount, wordCount: $wordCount, epithet: $epithet, sentTo: $sentTo)';
}


}

/// @nodoc
abstract mixin class $ProphetSummaryCopyWith<$Res>  {
  factory $ProphetSummaryCopyWith(ProphetSummary value, $Res Function(ProphetSummary) _then) = _$ProphetSummaryCopyWithImpl;
@useResult
$Res call({
 String id, int number, LocalizedText name, LocalizedText summary, ReviewInfo review, int sectionCount, int wordCount, LocalizedText? epithet, LocalizedText? sentTo
});


$LocalizedTextCopyWith<$Res> get name;$LocalizedTextCopyWith<$Res> get summary;$ReviewInfoCopyWith<$Res> get review;$LocalizedTextCopyWith<$Res>? get epithet;$LocalizedTextCopyWith<$Res>? get sentTo;

}
/// @nodoc
class _$ProphetSummaryCopyWithImpl<$Res>
    implements $ProphetSummaryCopyWith<$Res> {
  _$ProphetSummaryCopyWithImpl(this._self, this._then);

  final ProphetSummary _self;
  final $Res Function(ProphetSummary) _then;

/// Create a copy of ProphetSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? number = null,Object? name = null,Object? summary = null,Object? review = null,Object? sectionCount = null,Object? wordCount = null,Object? epithet = freezed,Object? sentTo = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedText,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as LocalizedText,review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as ReviewInfo,sectionCount: null == sectionCount ? _self.sectionCount : sectionCount // ignore: cast_nullable_to_non_nullable
as int,wordCount: null == wordCount ? _self.wordCount : wordCount // ignore: cast_nullable_to_non_nullable
as int,epithet: freezed == epithet ? _self.epithet : epithet // ignore: cast_nullable_to_non_nullable
as LocalizedText?,sentTo: freezed == sentTo ? _self.sentTo : sentTo // ignore: cast_nullable_to_non_nullable
as LocalizedText?,
  ));
}
/// Create a copy of ProphetSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get name {
  
  return $LocalizedTextCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of ProphetSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get summary {
  
  return $LocalizedTextCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of ProphetSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewInfoCopyWith<$Res> get review {
  
  return $ReviewInfoCopyWith<$Res>(_self.review, (value) {
    return _then(_self.copyWith(review: value));
  });
}/// Create a copy of ProphetSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res>? get epithet {
    if (_self.epithet == null) {
    return null;
  }

  return $LocalizedTextCopyWith<$Res>(_self.epithet!, (value) {
    return _then(_self.copyWith(epithet: value));
  });
}/// Create a copy of ProphetSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res>? get sentTo {
    if (_self.sentTo == null) {
    return null;
  }

  return $LocalizedTextCopyWith<$Res>(_self.sentTo!, (value) {
    return _then(_self.copyWith(sentTo: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProphetSummary].
extension ProphetSummaryPatterns on ProphetSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProphetSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProphetSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProphetSummary value)  $default,){
final _that = this;
switch (_that) {
case _ProphetSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProphetSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ProphetSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int number,  LocalizedText name,  LocalizedText summary,  ReviewInfo review,  int sectionCount,  int wordCount,  LocalizedText? epithet,  LocalizedText? sentTo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProphetSummary() when $default != null:
return $default(_that.id,_that.number,_that.name,_that.summary,_that.review,_that.sectionCount,_that.wordCount,_that.epithet,_that.sentTo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int number,  LocalizedText name,  LocalizedText summary,  ReviewInfo review,  int sectionCount,  int wordCount,  LocalizedText? epithet,  LocalizedText? sentTo)  $default,) {final _that = this;
switch (_that) {
case _ProphetSummary():
return $default(_that.id,_that.number,_that.name,_that.summary,_that.review,_that.sectionCount,_that.wordCount,_that.epithet,_that.sentTo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int number,  LocalizedText name,  LocalizedText summary,  ReviewInfo review,  int sectionCount,  int wordCount,  LocalizedText? epithet,  LocalizedText? sentTo)?  $default,) {final _that = this;
switch (_that) {
case _ProphetSummary() when $default != null:
return $default(_that.id,_that.number,_that.name,_that.summary,_that.review,_that.sectionCount,_that.wordCount,_that.epithet,_that.sentTo);case _:
  return null;

}
}

}

/// @nodoc


class _ProphetSummary implements ProphetSummary {
  const _ProphetSummary({required this.id, required this.number, required this.name, required this.summary, required this.review, required this.sectionCount, required this.wordCount, this.epithet, this.sentTo});
  

@override final  String id;
/// 1-based position in the reading order.
@override final  int number;
@override final  LocalizedText name;
@override final  LocalizedText summary;
@override final  ReviewInfo review;
@override final  int sectionCount;
@override final  int wordCount;
@override final  LocalizedText? epithet;
@override final  LocalizedText? sentTo;

/// Create a copy of ProphetSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProphetSummaryCopyWith<_ProphetSummary> get copyWith => __$ProphetSummaryCopyWithImpl<_ProphetSummary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProphetSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.name, name) || other.name == name)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.review, review) || other.review == review)&&(identical(other.sectionCount, sectionCount) || other.sectionCount == sectionCount)&&(identical(other.wordCount, wordCount) || other.wordCount == wordCount)&&(identical(other.epithet, epithet) || other.epithet == epithet)&&(identical(other.sentTo, sentTo) || other.sentTo == sentTo));
}


@override
int get hashCode => Object.hash(runtimeType,id,number,name,summary,review,sectionCount,wordCount,epithet,sentTo);

@override
String toString() {
  return 'ProphetSummary(id: $id, number: $number, name: $name, summary: $summary, review: $review, sectionCount: $sectionCount, wordCount: $wordCount, epithet: $epithet, sentTo: $sentTo)';
}


}

/// @nodoc
abstract mixin class _$ProphetSummaryCopyWith<$Res> implements $ProphetSummaryCopyWith<$Res> {
  factory _$ProphetSummaryCopyWith(_ProphetSummary value, $Res Function(_ProphetSummary) _then) = __$ProphetSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, int number, LocalizedText name, LocalizedText summary, ReviewInfo review, int sectionCount, int wordCount, LocalizedText? epithet, LocalizedText? sentTo
});


@override $LocalizedTextCopyWith<$Res> get name;@override $LocalizedTextCopyWith<$Res> get summary;@override $ReviewInfoCopyWith<$Res> get review;@override $LocalizedTextCopyWith<$Res>? get epithet;@override $LocalizedTextCopyWith<$Res>? get sentTo;

}
/// @nodoc
class __$ProphetSummaryCopyWithImpl<$Res>
    implements _$ProphetSummaryCopyWith<$Res> {
  __$ProphetSummaryCopyWithImpl(this._self, this._then);

  final _ProphetSummary _self;
  final $Res Function(_ProphetSummary) _then;

/// Create a copy of ProphetSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? number = null,Object? name = null,Object? summary = null,Object? review = null,Object? sectionCount = null,Object? wordCount = null,Object? epithet = freezed,Object? sentTo = freezed,}) {
  return _then(_ProphetSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedText,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as LocalizedText,review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as ReviewInfo,sectionCount: null == sectionCount ? _self.sectionCount : sectionCount // ignore: cast_nullable_to_non_nullable
as int,wordCount: null == wordCount ? _self.wordCount : wordCount // ignore: cast_nullable_to_non_nullable
as int,epithet: freezed == epithet ? _self.epithet : epithet // ignore: cast_nullable_to_non_nullable
as LocalizedText?,sentTo: freezed == sentTo ? _self.sentTo : sentTo // ignore: cast_nullable_to_non_nullable
as LocalizedText?,
  ));
}

/// Create a copy of ProphetSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get name {
  
  return $LocalizedTextCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of ProphetSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get summary {
  
  return $LocalizedTextCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of ProphetSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewInfoCopyWith<$Res> get review {
  
  return $ReviewInfoCopyWith<$Res>(_self.review, (value) {
    return _then(_self.copyWith(review: value));
  });
}/// Create a copy of ProphetSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res>? get epithet {
    if (_self.epithet == null) {
    return null;
  }

  return $LocalizedTextCopyWith<$Res>(_self.epithet!, (value) {
    return _then(_self.copyWith(epithet: value));
  });
}/// Create a copy of ProphetSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res>? get sentTo {
    if (_self.sentTo == null) {
    return null;
  }

  return $LocalizedTextCopyWith<$Res>(_self.sentTo!, (value) {
    return _then(_self.copyWith(sentTo: value));
  });
}
}

/// @nodoc
mixin _$ProphetSection {

 String get id; LocalizedText get title; List<ContentBlock> get blocks;/// Fingerprint of the passage; changes whenever it is edited.
 String get revision;
/// Create a copy of ProphetSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProphetSectionCopyWith<ProphetSection> get copyWith => _$ProphetSectionCopyWithImpl<ProphetSection>(this as ProphetSection, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProphetSection&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.blocks, blocks)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(blocks),revision);

@override
String toString() {
  return 'ProphetSection(id: $id, title: $title, blocks: $blocks, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $ProphetSectionCopyWith<$Res>  {
  factory $ProphetSectionCopyWith(ProphetSection value, $Res Function(ProphetSection) _then) = _$ProphetSectionCopyWithImpl;
@useResult
$Res call({
 String id, LocalizedText title, List<ContentBlock> blocks, String revision
});


$LocalizedTextCopyWith<$Res> get title;

}
/// @nodoc
class _$ProphetSectionCopyWithImpl<$Res>
    implements $ProphetSectionCopyWith<$Res> {
  _$ProphetSectionCopyWithImpl(this._self, this._then);

  final ProphetSection _self;
  final $Res Function(ProphetSection) _then;

/// Create a copy of ProphetSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? blocks = null,Object? revision = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,blocks: null == blocks ? _self.blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<ContentBlock>,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of ProphetSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProphetSection].
extension ProphetSectionPatterns on ProphetSection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProphetSection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProphetSection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProphetSection value)  $default,){
final _that = this;
switch (_that) {
case _ProphetSection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProphetSection value)?  $default,){
final _that = this;
switch (_that) {
case _ProphetSection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  LocalizedText title,  List<ContentBlock> blocks,  String revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProphetSection() when $default != null:
return $default(_that.id,_that.title,_that.blocks,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  LocalizedText title,  List<ContentBlock> blocks,  String revision)  $default,) {final _that = this;
switch (_that) {
case _ProphetSection():
return $default(_that.id,_that.title,_that.blocks,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  LocalizedText title,  List<ContentBlock> blocks,  String revision)?  $default,) {final _that = this;
switch (_that) {
case _ProphetSection() when $default != null:
return $default(_that.id,_that.title,_that.blocks,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _ProphetSection implements ProphetSection {
  const _ProphetSection({required this.id, required this.title, required final  List<ContentBlock> blocks, required this.revision}): _blocks = blocks;
  

@override final  String id;
@override final  LocalizedText title;
 final  List<ContentBlock> _blocks;
@override List<ContentBlock> get blocks {
  if (_blocks is EqualUnmodifiableListView) return _blocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blocks);
}

/// Fingerprint of the passage; changes whenever it is edited.
@override final  String revision;

/// Create a copy of ProphetSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProphetSectionCopyWith<_ProphetSection> get copyWith => __$ProphetSectionCopyWithImpl<_ProphetSection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProphetSection&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._blocks, _blocks)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(_blocks),revision);

@override
String toString() {
  return 'ProphetSection(id: $id, title: $title, blocks: $blocks, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$ProphetSectionCopyWith<$Res> implements $ProphetSectionCopyWith<$Res> {
  factory _$ProphetSectionCopyWith(_ProphetSection value, $Res Function(_ProphetSection) _then) = __$ProphetSectionCopyWithImpl;
@override @useResult
$Res call({
 String id, LocalizedText title, List<ContentBlock> blocks, String revision
});


@override $LocalizedTextCopyWith<$Res> get title;

}
/// @nodoc
class __$ProphetSectionCopyWithImpl<$Res>
    implements _$ProphetSectionCopyWith<$Res> {
  __$ProphetSectionCopyWithImpl(this._self, this._then);

  final _ProphetSection _self;
  final $Res Function(_ProphetSection) _then;

/// Create a copy of ProphetSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? blocks = null,Object? revision = null,}) {
  return _then(_ProphetSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,blocks: null == blocks ? _self._blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<ContentBlock>,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of ProphetSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}
}

/// @nodoc
mixin _$Prophet {

 String get id; int get number; LocalizedText get name; LocalizedText get summary; List<String> get references; List<ProphetSection> get sections; ReviewInfo get review; LocalizedText? get epithet; LocalizedText? get sentTo; List<int> get surahs; List<String> get placeIds; List<String> get visualIds;/// «في سطور», read aloud with the prophet's film.
 List<OverviewFact> get overview;
/// Create a copy of Prophet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProphetCopyWith<Prophet> get copyWith => _$ProphetCopyWithImpl<Prophet>(this as Prophet, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Prophet&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.name, name) || other.name == name)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.references, references)&&const DeepCollectionEquality().equals(other.sections, sections)&&(identical(other.review, review) || other.review == review)&&(identical(other.epithet, epithet) || other.epithet == epithet)&&(identical(other.sentTo, sentTo) || other.sentTo == sentTo)&&const DeepCollectionEquality().equals(other.surahs, surahs)&&const DeepCollectionEquality().equals(other.placeIds, placeIds)&&const DeepCollectionEquality().equals(other.visualIds, visualIds)&&const DeepCollectionEquality().equals(other.overview, overview));
}


@override
int get hashCode => Object.hash(runtimeType,id,number,name,summary,const DeepCollectionEquality().hash(references),const DeepCollectionEquality().hash(sections),review,epithet,sentTo,const DeepCollectionEquality().hash(surahs),const DeepCollectionEquality().hash(placeIds),const DeepCollectionEquality().hash(visualIds),const DeepCollectionEquality().hash(overview));

@override
String toString() {
  return 'Prophet(id: $id, number: $number, name: $name, summary: $summary, references: $references, sections: $sections, review: $review, epithet: $epithet, sentTo: $sentTo, surahs: $surahs, placeIds: $placeIds, visualIds: $visualIds, overview: $overview)';
}


}

/// @nodoc
abstract mixin class $ProphetCopyWith<$Res>  {
  factory $ProphetCopyWith(Prophet value, $Res Function(Prophet) _then) = _$ProphetCopyWithImpl;
@useResult
$Res call({
 String id, int number, LocalizedText name, LocalizedText summary, List<String> references, List<ProphetSection> sections, ReviewInfo review, LocalizedText? epithet, LocalizedText? sentTo, List<int> surahs, List<String> placeIds, List<String> visualIds, List<OverviewFact> overview
});


$LocalizedTextCopyWith<$Res> get name;$LocalizedTextCopyWith<$Res> get summary;$ReviewInfoCopyWith<$Res> get review;$LocalizedTextCopyWith<$Res>? get epithet;$LocalizedTextCopyWith<$Res>? get sentTo;

}
/// @nodoc
class _$ProphetCopyWithImpl<$Res>
    implements $ProphetCopyWith<$Res> {
  _$ProphetCopyWithImpl(this._self, this._then);

  final Prophet _self;
  final $Res Function(Prophet) _then;

/// Create a copy of Prophet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? number = null,Object? name = null,Object? summary = null,Object? references = null,Object? sections = null,Object? review = null,Object? epithet = freezed,Object? sentTo = freezed,Object? surahs = null,Object? placeIds = null,Object? visualIds = null,Object? overview = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedText,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as LocalizedText,references: null == references ? _self.references : references // ignore: cast_nullable_to_non_nullable
as List<String>,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<ProphetSection>,review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as ReviewInfo,epithet: freezed == epithet ? _self.epithet : epithet // ignore: cast_nullable_to_non_nullable
as LocalizedText?,sentTo: freezed == sentTo ? _self.sentTo : sentTo // ignore: cast_nullable_to_non_nullable
as LocalizedText?,surahs: null == surahs ? _self.surahs : surahs // ignore: cast_nullable_to_non_nullable
as List<int>,placeIds: null == placeIds ? _self.placeIds : placeIds // ignore: cast_nullable_to_non_nullable
as List<String>,visualIds: null == visualIds ? _self.visualIds : visualIds // ignore: cast_nullable_to_non_nullable
as List<String>,overview: null == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as List<OverviewFact>,
  ));
}
/// Create a copy of Prophet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get name {
  
  return $LocalizedTextCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of Prophet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get summary {
  
  return $LocalizedTextCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of Prophet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewInfoCopyWith<$Res> get review {
  
  return $ReviewInfoCopyWith<$Res>(_self.review, (value) {
    return _then(_self.copyWith(review: value));
  });
}/// Create a copy of Prophet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res>? get epithet {
    if (_self.epithet == null) {
    return null;
  }

  return $LocalizedTextCopyWith<$Res>(_self.epithet!, (value) {
    return _then(_self.copyWith(epithet: value));
  });
}/// Create a copy of Prophet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res>? get sentTo {
    if (_self.sentTo == null) {
    return null;
  }

  return $LocalizedTextCopyWith<$Res>(_self.sentTo!, (value) {
    return _then(_self.copyWith(sentTo: value));
  });
}
}


/// Adds pattern-matching-related methods to [Prophet].
extension ProphetPatterns on Prophet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Prophet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Prophet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Prophet value)  $default,){
final _that = this;
switch (_that) {
case _Prophet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Prophet value)?  $default,){
final _that = this;
switch (_that) {
case _Prophet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int number,  LocalizedText name,  LocalizedText summary,  List<String> references,  List<ProphetSection> sections,  ReviewInfo review,  LocalizedText? epithet,  LocalizedText? sentTo,  List<int> surahs,  List<String> placeIds,  List<String> visualIds,  List<OverviewFact> overview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Prophet() when $default != null:
return $default(_that.id,_that.number,_that.name,_that.summary,_that.references,_that.sections,_that.review,_that.epithet,_that.sentTo,_that.surahs,_that.placeIds,_that.visualIds,_that.overview);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int number,  LocalizedText name,  LocalizedText summary,  List<String> references,  List<ProphetSection> sections,  ReviewInfo review,  LocalizedText? epithet,  LocalizedText? sentTo,  List<int> surahs,  List<String> placeIds,  List<String> visualIds,  List<OverviewFact> overview)  $default,) {final _that = this;
switch (_that) {
case _Prophet():
return $default(_that.id,_that.number,_that.name,_that.summary,_that.references,_that.sections,_that.review,_that.epithet,_that.sentTo,_that.surahs,_that.placeIds,_that.visualIds,_that.overview);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int number,  LocalizedText name,  LocalizedText summary,  List<String> references,  List<ProphetSection> sections,  ReviewInfo review,  LocalizedText? epithet,  LocalizedText? sentTo,  List<int> surahs,  List<String> placeIds,  List<String> visualIds,  List<OverviewFact> overview)?  $default,) {final _that = this;
switch (_that) {
case _Prophet() when $default != null:
return $default(_that.id,_that.number,_that.name,_that.summary,_that.references,_that.sections,_that.review,_that.epithet,_that.sentTo,_that.surahs,_that.placeIds,_that.visualIds,_that.overview);case _:
  return null;

}
}

}

/// @nodoc


class _Prophet implements Prophet {
  const _Prophet({required this.id, required this.number, required this.name, required this.summary, required final  List<String> references, required final  List<ProphetSection> sections, required this.review, this.epithet, this.sentTo, final  List<int> surahs = const <int>[], final  List<String> placeIds = const <String>[], final  List<String> visualIds = const <String>[], final  List<OverviewFact> overview = const <OverviewFact>[]}): _references = references,_sections = sections,_surahs = surahs,_placeIds = placeIds,_visualIds = visualIds,_overview = overview;
  

@override final  String id;
@override final  int number;
@override final  LocalizedText name;
@override final  LocalizedText summary;
 final  List<String> _references;
@override List<String> get references {
  if (_references is EqualUnmodifiableListView) return _references;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_references);
}

 final  List<ProphetSection> _sections;
@override List<ProphetSection> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}

@override final  ReviewInfo review;
@override final  LocalizedText? epithet;
@override final  LocalizedText? sentTo;
 final  List<int> _surahs;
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

/// «في سطور», read aloud with the prophet's film.
 final  List<OverviewFact> _overview;
/// «في سطور», read aloud with the prophet's film.
@override@JsonKey() List<OverviewFact> get overview {
  if (_overview is EqualUnmodifiableListView) return _overview;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_overview);
}


/// Create a copy of Prophet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProphetCopyWith<_Prophet> get copyWith => __$ProphetCopyWithImpl<_Prophet>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Prophet&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.name, name) || other.name == name)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other._references, _references)&&const DeepCollectionEquality().equals(other._sections, _sections)&&(identical(other.review, review) || other.review == review)&&(identical(other.epithet, epithet) || other.epithet == epithet)&&(identical(other.sentTo, sentTo) || other.sentTo == sentTo)&&const DeepCollectionEquality().equals(other._surahs, _surahs)&&const DeepCollectionEquality().equals(other._placeIds, _placeIds)&&const DeepCollectionEquality().equals(other._visualIds, _visualIds)&&const DeepCollectionEquality().equals(other._overview, _overview));
}


@override
int get hashCode => Object.hash(runtimeType,id,number,name,summary,const DeepCollectionEquality().hash(_references),const DeepCollectionEquality().hash(_sections),review,epithet,sentTo,const DeepCollectionEquality().hash(_surahs),const DeepCollectionEquality().hash(_placeIds),const DeepCollectionEquality().hash(_visualIds),const DeepCollectionEquality().hash(_overview));

@override
String toString() {
  return 'Prophet(id: $id, number: $number, name: $name, summary: $summary, references: $references, sections: $sections, review: $review, epithet: $epithet, sentTo: $sentTo, surahs: $surahs, placeIds: $placeIds, visualIds: $visualIds, overview: $overview)';
}


}

/// @nodoc
abstract mixin class _$ProphetCopyWith<$Res> implements $ProphetCopyWith<$Res> {
  factory _$ProphetCopyWith(_Prophet value, $Res Function(_Prophet) _then) = __$ProphetCopyWithImpl;
@override @useResult
$Res call({
 String id, int number, LocalizedText name, LocalizedText summary, List<String> references, List<ProphetSection> sections, ReviewInfo review, LocalizedText? epithet, LocalizedText? sentTo, List<int> surahs, List<String> placeIds, List<String> visualIds, List<OverviewFact> overview
});


@override $LocalizedTextCopyWith<$Res> get name;@override $LocalizedTextCopyWith<$Res> get summary;@override $ReviewInfoCopyWith<$Res> get review;@override $LocalizedTextCopyWith<$Res>? get epithet;@override $LocalizedTextCopyWith<$Res>? get sentTo;

}
/// @nodoc
class __$ProphetCopyWithImpl<$Res>
    implements _$ProphetCopyWith<$Res> {
  __$ProphetCopyWithImpl(this._self, this._then);

  final _Prophet _self;
  final $Res Function(_Prophet) _then;

/// Create a copy of Prophet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? number = null,Object? name = null,Object? summary = null,Object? references = null,Object? sections = null,Object? review = null,Object? epithet = freezed,Object? sentTo = freezed,Object? surahs = null,Object? placeIds = null,Object? visualIds = null,Object? overview = null,}) {
  return _then(_Prophet(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedText,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as LocalizedText,references: null == references ? _self._references : references // ignore: cast_nullable_to_non_nullable
as List<String>,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<ProphetSection>,review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as ReviewInfo,epithet: freezed == epithet ? _self.epithet : epithet // ignore: cast_nullable_to_non_nullable
as LocalizedText?,sentTo: freezed == sentTo ? _self.sentTo : sentTo // ignore: cast_nullable_to_non_nullable
as LocalizedText?,surahs: null == surahs ? _self._surahs : surahs // ignore: cast_nullable_to_non_nullable
as List<int>,placeIds: null == placeIds ? _self._placeIds : placeIds // ignore: cast_nullable_to_non_nullable
as List<String>,visualIds: null == visualIds ? _self._visualIds : visualIds // ignore: cast_nullable_to_non_nullable
as List<String>,overview: null == overview ? _self._overview : overview // ignore: cast_nullable_to_non_nullable
as List<OverviewFact>,
  ));
}

/// Create a copy of Prophet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get name {
  
  return $LocalizedTextCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of Prophet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get summary {
  
  return $LocalizedTextCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of Prophet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewInfoCopyWith<$Res> get review {
  
  return $ReviewInfoCopyWith<$Res>(_self.review, (value) {
    return _then(_self.copyWith(review: value));
  });
}/// Create a copy of Prophet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res>? get epithet {
    if (_self.epithet == null) {
    return null;
  }

  return $LocalizedTextCopyWith<$Res>(_self.epithet!, (value) {
    return _then(_self.copyWith(epithet: value));
  });
}/// Create a copy of Prophet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res>? get sentTo {
    if (_self.sentTo == null) {
    return null;
  }

  return $LocalizedTextCopyWith<$Res>(_self.sentTo!, (value) {
    return _then(_self.copyWith(sentTo: value));
  });
}
}

/// @nodoc
mixin _$ProphetsIndex {

 ProphetsCollection get collection; List<ProphetSummary> get prophets;
/// Create a copy of ProphetsIndex
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProphetsIndexCopyWith<ProphetsIndex> get copyWith => _$ProphetsIndexCopyWithImpl<ProphetsIndex>(this as ProphetsIndex, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProphetsIndex&&(identical(other.collection, collection) || other.collection == collection)&&const DeepCollectionEquality().equals(other.prophets, prophets));
}


@override
int get hashCode => Object.hash(runtimeType,collection,const DeepCollectionEquality().hash(prophets));

@override
String toString() {
  return 'ProphetsIndex(collection: $collection, prophets: $prophets)';
}


}

/// @nodoc
abstract mixin class $ProphetsIndexCopyWith<$Res>  {
  factory $ProphetsIndexCopyWith(ProphetsIndex value, $Res Function(ProphetsIndex) _then) = _$ProphetsIndexCopyWithImpl;
@useResult
$Res call({
 ProphetsCollection collection, List<ProphetSummary> prophets
});


$ProphetsCollectionCopyWith<$Res> get collection;

}
/// @nodoc
class _$ProphetsIndexCopyWithImpl<$Res>
    implements $ProphetsIndexCopyWith<$Res> {
  _$ProphetsIndexCopyWithImpl(this._self, this._then);

  final ProphetsIndex _self;
  final $Res Function(ProphetsIndex) _then;

/// Create a copy of ProphetsIndex
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? collection = null,Object? prophets = null,}) {
  return _then(_self.copyWith(
collection: null == collection ? _self.collection : collection // ignore: cast_nullable_to_non_nullable
as ProphetsCollection,prophets: null == prophets ? _self.prophets : prophets // ignore: cast_nullable_to_non_nullable
as List<ProphetSummary>,
  ));
}
/// Create a copy of ProphetsIndex
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProphetsCollectionCopyWith<$Res> get collection {
  
  return $ProphetsCollectionCopyWith<$Res>(_self.collection, (value) {
    return _then(_self.copyWith(collection: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProphetsIndex].
extension ProphetsIndexPatterns on ProphetsIndex {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProphetsIndex value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProphetsIndex() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProphetsIndex value)  $default,){
final _that = this;
switch (_that) {
case _ProphetsIndex():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProphetsIndex value)?  $default,){
final _that = this;
switch (_that) {
case _ProphetsIndex() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProphetsCollection collection,  List<ProphetSummary> prophets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProphetsIndex() when $default != null:
return $default(_that.collection,_that.prophets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProphetsCollection collection,  List<ProphetSummary> prophets)  $default,) {final _that = this;
switch (_that) {
case _ProphetsIndex():
return $default(_that.collection,_that.prophets);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProphetsCollection collection,  List<ProphetSummary> prophets)?  $default,) {final _that = this;
switch (_that) {
case _ProphetsIndex() when $default != null:
return $default(_that.collection,_that.prophets);case _:
  return null;

}
}

}

/// @nodoc


class _ProphetsIndex implements ProphetsIndex {
  const _ProphetsIndex({required this.collection, required final  List<ProphetSummary> prophets}): _prophets = prophets;
  

@override final  ProphetsCollection collection;
 final  List<ProphetSummary> _prophets;
@override List<ProphetSummary> get prophets {
  if (_prophets is EqualUnmodifiableListView) return _prophets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_prophets);
}


/// Create a copy of ProphetsIndex
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProphetsIndexCopyWith<_ProphetsIndex> get copyWith => __$ProphetsIndexCopyWithImpl<_ProphetsIndex>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProphetsIndex&&(identical(other.collection, collection) || other.collection == collection)&&const DeepCollectionEquality().equals(other._prophets, _prophets));
}


@override
int get hashCode => Object.hash(runtimeType,collection,const DeepCollectionEquality().hash(_prophets));

@override
String toString() {
  return 'ProphetsIndex(collection: $collection, prophets: $prophets)';
}


}

/// @nodoc
abstract mixin class _$ProphetsIndexCopyWith<$Res> implements $ProphetsIndexCopyWith<$Res> {
  factory _$ProphetsIndexCopyWith(_ProphetsIndex value, $Res Function(_ProphetsIndex) _then) = __$ProphetsIndexCopyWithImpl;
@override @useResult
$Res call({
 ProphetsCollection collection, List<ProphetSummary> prophets
});


@override $ProphetsCollectionCopyWith<$Res> get collection;

}
/// @nodoc
class __$ProphetsIndexCopyWithImpl<$Res>
    implements _$ProphetsIndexCopyWith<$Res> {
  __$ProphetsIndexCopyWithImpl(this._self, this._then);

  final _ProphetsIndex _self;
  final $Res Function(_ProphetsIndex) _then;

/// Create a copy of ProphetsIndex
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? collection = null,Object? prophets = null,}) {
  return _then(_ProphetsIndex(
collection: null == collection ? _self.collection : collection // ignore: cast_nullable_to_non_nullable
as ProphetsCollection,prophets: null == prophets ? _self._prophets : prophets // ignore: cast_nullable_to_non_nullable
as List<ProphetSummary>,
  ));
}

/// Create a copy of ProphetsIndex
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProphetsCollectionCopyWith<$Res> get collection {
  
  return $ProphetsCollectionCopyWith<$Res>(_self.collection, (value) {
    return _then(_self.copyWith(collection: value));
  });
}
}

// dart format on
