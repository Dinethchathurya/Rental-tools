// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$User {

 String get name; String get email;
/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserCopyWith<User> get copyWith => _$UserCopyWithImpl<User>(this as User, _$identity);

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as User;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is User&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as User;
  return Object.hash(runtimeType,_this.name,_this.email);
}

@override
String toString() {
  final _this = this as User;
  return 'User(name: ${_this.name}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $UserCopyWith<$Res>  {
  factory $UserCopyWith(User value, $Res Function(User) _then) = _$UserCopyWithImpl;
@useResult
$Res call({
 String name, String email
});




}
/// @nodoc
class _$UserCopyWithImpl<$Res>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._self, this._then);

  final User _self;
  final $Res Function(User) _then;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? email = null,}) {
  return _then(User(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [User].
extension UserPatterns on User {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _User value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _User() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _User value)  $default,){
final _that = this;
switch (_that) {
case _User():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _User value)?  $default,){
final _that = this;
switch (_that) {
case _User() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _User() when $default != null:
return $default(_that.name,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String email)  $default,) {final _that = this;
switch (_that) {
case _User():
return $default(_that.name,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String email)?  $default,) {final _that = this;
switch (_that) {
case _User() when $default != null:
return $default(_that.name,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _User implements User {
  const _User({required this.name, required this.email});
  factory _User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

@override final  String name;
@override final  String email;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserCopyWith<_User> get copyWith => __$UserCopyWithImpl<_User>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _User&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,email);
}

@override
String toString() {
    return 'User(name: $name, email: $email)';
}


}

/// @nodoc
abstract mixin class _$UserCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$UserCopyWith(_User value, $Res Function(_User) _then) = __$UserCopyWithImpl;
@override @useResult
$Res call({
 String name, String email
});




}
/// @nodoc
class __$UserCopyWithImpl<$Res>
    implements _$UserCopyWith<$Res> {
  __$UserCopyWithImpl(this._self, this._then);

  final _User _self;
  final $Res Function(_User) _then;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,}) {
  return _then(_User(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BusinessSettings {

 String get name; String get contact; String get currency; int get minimum; bool get dark; User get owner;
/// Create a copy of BusinessSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessSettingsCopyWith<BusinessSettings> get copyWith => _$BusinessSettingsCopyWithImpl<BusinessSettings>(this as BusinessSettings, _$identity);

  /// Serializes this BusinessSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BusinessSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessSettings&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.contact, _this.contact) || other.contact == _this.contact)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.minimum, _this.minimum) || other.minimum == _this.minimum)&&(identical(other.dark, _this.dark) || other.dark == _this.dark)&&(identical(other.owner, _this.owner) || other.owner == _this.owner));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BusinessSettings;
  return Object.hash(runtimeType,_this.name,_this.contact,_this.currency,_this.minimum,_this.dark,_this.owner);
}

@override
String toString() {
  final _this = this as BusinessSettings;
  return 'BusinessSettings(name: ${_this.name}, contact: ${_this.contact}, currency: ${_this.currency}, minimum: ${_this.minimum}, dark: ${_this.dark}, owner: ${_this.owner})';
}


}

/// @nodoc
abstract mixin class $BusinessSettingsCopyWith<$Res>  {
  factory $BusinessSettingsCopyWith(BusinessSettings value, $Res Function(BusinessSettings) _then) = _$BusinessSettingsCopyWithImpl;
@useResult
$Res call({
 String name, String contact, String currency, int minimum, bool dark, User owner
});


$UserCopyWith<$Res> get owner;

}
/// @nodoc
class _$BusinessSettingsCopyWithImpl<$Res>
    implements $BusinessSettingsCopyWith<$Res> {
  _$BusinessSettingsCopyWithImpl(this._self, this._then);

  final BusinessSettings _self;
  final $Res Function(BusinessSettings) _then;

/// Create a copy of BusinessSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? contact = null,Object? currency = null,Object? minimum = null,Object? dark = null,Object? owner = null,}) {
  return _then(BusinessSettings(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,contact: null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,minimum: null == minimum ? _self.minimum : minimum // ignore: cast_nullable_to_non_nullable
as int,dark: null == dark ? _self.dark : dark // ignore: cast_nullable_to_non_nullable
as bool,owner: null == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as User,
  ));
}
/// Create a copy of BusinessSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get owner {
  
  return $UserCopyWith<$Res>(_self.owner, (value) {
    return _then(_self.copyWith(owner: value));
  });
}
}


/// Adds pattern-matching-related methods to [BusinessSettings].
extension BusinessSettingsPatterns on BusinessSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessSettings value)  $default,){
final _that = this;
switch (_that) {
case _BusinessSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessSettings value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String contact,  String currency,  int minimum,  bool dark,  User owner)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessSettings() when $default != null:
return $default(_that.name,_that.contact,_that.currency,_that.minimum,_that.dark,_that.owner);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String contact,  String currency,  int minimum,  bool dark,  User owner)  $default,) {final _that = this;
switch (_that) {
case _BusinessSettings():
return $default(_that.name,_that.contact,_that.currency,_that.minimum,_that.dark,_that.owner);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String contact,  String currency,  int minimum,  bool dark,  User owner)?  $default,) {final _that = this;
switch (_that) {
case _BusinessSettings() when $default != null:
return $default(_that.name,_that.contact,_that.currency,_that.minimum,_that.dark,_that.owner);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BusinessSettings implements BusinessSettings {
  const _BusinessSettings({required this.name, required this.contact, required this.currency, required this.minimum, required this.dark, required this.owner});
  factory _BusinessSettings.fromJson(Map<String, dynamic> json) => _$BusinessSettingsFromJson(json);

@override final  String name;
@override final  String contact;
@override final  String currency;
@override final  int minimum;
@override final  bool dark;
@override final  User owner;

/// Create a copy of BusinessSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessSettingsCopyWith<_BusinessSettings> get copyWith => __$BusinessSettingsCopyWithImpl<_BusinessSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BusinessSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessSettings&&(identical(other.name, name) || other.name == name)&&(identical(other.contact, contact) || other.contact == contact)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.minimum, minimum) || other.minimum == minimum)&&(identical(other.dark, dark) || other.dark == dark)&&(identical(other.owner, owner) || other.owner == owner));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,contact,currency,minimum,dark,owner);
}

@override
String toString() {
    return 'BusinessSettings(name: $name, contact: $contact, currency: $currency, minimum: $minimum, dark: $dark, owner: $owner)';
}


}

/// @nodoc
abstract mixin class _$BusinessSettingsCopyWith<$Res> implements $BusinessSettingsCopyWith<$Res> {
  factory _$BusinessSettingsCopyWith(_BusinessSettings value, $Res Function(_BusinessSettings) _then) = __$BusinessSettingsCopyWithImpl;
@override @useResult
$Res call({
 String name, String contact, String currency, int minimum, bool dark, User owner
});


@override $UserCopyWith<$Res> get owner;

}
/// @nodoc
class __$BusinessSettingsCopyWithImpl<$Res>
    implements _$BusinessSettingsCopyWith<$Res> {
  __$BusinessSettingsCopyWithImpl(this._self, this._then);

  final _BusinessSettings _self;
  final $Res Function(_BusinessSettings) _then;

/// Create a copy of BusinessSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? contact = null,Object? currency = null,Object? minimum = null,Object? dark = null,Object? owner = null,}) {
  return _then(_BusinessSettings(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,contact: null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,minimum: null == minimum ? _self.minimum : minimum // ignore: cast_nullable_to_non_nullable
as int,dark: null == dark ? _self.dark : dark // ignore: cast_nullable_to_non_nullable
as bool,owner: null == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as User,
  ));
}

/// Create a copy of BusinessSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get owner {
  
  return $UserCopyWith<$Res>(_self.owner, (value) {
    return _then(_self.copyWith(owner: value));
  });
}
}


/// @nodoc
mixin _$Category {

 String get id; String get name;
/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryCopyWith<Category> get copyWith => _$CategoryCopyWithImpl<Category>(this as Category, _$identity);

  /// Serializes this Category to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Category;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Category&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Category;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as Category;
  return 'Category(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $CategoryCopyWith<$Res>  {
  factory $CategoryCopyWith(Category value, $Res Function(Category) _then) = _$CategoryCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$CategoryCopyWithImpl<$Res>
    implements $CategoryCopyWith<$Res> {
  _$CategoryCopyWithImpl(this._self, this._then);

  final Category _self;
  final $Res Function(Category) _then;

/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(Category(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Category].
extension CategoryPatterns on Category {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Category value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Category() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Category value)  $default,){
final _that = this;
switch (_that) {
case _Category():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Category value)?  $default,){
final _that = this;
switch (_that) {
case _Category() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _Category():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Category implements Category {
  const _Category({required this.id, required this.name});
  factory _Category.fromJson(Map<String, dynamic> json) => _$CategoryFromJson(json);

@override final  String id;
@override final  String name;

/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryCopyWith<_Category> get copyWith => __$CategoryCopyWithImpl<_Category>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Category&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'Category(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$CategoryCopyWith<$Res> implements $CategoryCopyWith<$Res> {
  factory _$CategoryCopyWith(_Category value, $Res Function(_Category) _then) = __$CategoryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$CategoryCopyWithImpl<$Res>
    implements _$CategoryCopyWith<$Res> {
  __$CategoryCopyWithImpl(this._self, this._then);

  final _Category _self;
  final $Res Function(_Category) _then;

/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_Category(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Tool {

 String get id; String get code; String get name; String get category; String get description; String get brand; String get model; int get rate; int get deposit; Condition get condition; Availability get status; String get notes;
/// Create a copy of Tool
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToolCopyWith<Tool> get copyWith => _$ToolCopyWithImpl<Tool>(this as Tool, _$identity);

  /// Serializes this Tool to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Tool;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Tool&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.rate, _this.rate) || other.rate == _this.rate)&&(identical(other.deposit, _this.deposit) || other.deposit == _this.deposit)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Tool;
  return Object.hash(runtimeType,_this.id,_this.code,_this.name,_this.category,_this.description,_this.brand,_this.model,_this.rate,_this.deposit,_this.condition,_this.status,_this.notes);
}

@override
String toString() {
  final _this = this as Tool;
  return 'Tool(id: ${_this.id}, code: ${_this.code}, name: ${_this.name}, category: ${_this.category}, description: ${_this.description}, brand: ${_this.brand}, model: ${_this.model}, rate: ${_this.rate}, deposit: ${_this.deposit}, condition: ${_this.condition}, status: ${_this.status}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $ToolCopyWith<$Res>  {
  factory $ToolCopyWith(Tool value, $Res Function(Tool) _then) = _$ToolCopyWithImpl;
@useResult
$Res call({
 String id, String code, String name, String category, String description, String brand, String model, int rate, int deposit, Condition condition, Availability status, String notes
});




}
/// @nodoc
class _$ToolCopyWithImpl<$Res>
    implements $ToolCopyWith<$Res> {
  _$ToolCopyWithImpl(this._self, this._then);

  final Tool _self;
  final $Res Function(Tool) _then;

/// Create a copy of Tool
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? name = null,Object? category = null,Object? description = null,Object? brand = null,Object? model = null,Object? rate = null,Object? deposit = null,Object? condition = null,Object? status = null,Object? notes = null,}) {
  return _then(Tool(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as int,deposit: null == deposit ? _self.deposit : deposit // ignore: cast_nullable_to_non_nullable
as int,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as Condition,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as Availability,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Tool].
extension ToolPatterns on Tool {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Tool value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Tool() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Tool value)  $default,){
final _that = this;
switch (_that) {
case _Tool():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Tool value)?  $default,){
final _that = this;
switch (_that) {
case _Tool() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  String name,  String category,  String description,  String brand,  String model,  int rate,  int deposit,  Condition condition,  Availability status,  String notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Tool() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.category,_that.description,_that.brand,_that.model,_that.rate,_that.deposit,_that.condition,_that.status,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  String name,  String category,  String description,  String brand,  String model,  int rate,  int deposit,  Condition condition,  Availability status,  String notes)  $default,) {final _that = this;
switch (_that) {
case _Tool():
return $default(_that.id,_that.code,_that.name,_that.category,_that.description,_that.brand,_that.model,_that.rate,_that.deposit,_that.condition,_that.status,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  String name,  String category,  String description,  String brand,  String model,  int rate,  int deposit,  Condition condition,  Availability status,  String notes)?  $default,) {final _that = this;
switch (_that) {
case _Tool() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.category,_that.description,_that.brand,_that.model,_that.rate,_that.deposit,_that.condition,_that.status,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Tool implements Tool {
  const _Tool({required this.id, required this.code, required this.name, required this.category, required this.description, required this.brand, required this.model, required this.rate, required this.deposit, required this.condition, required this.status, required this.notes});
  factory _Tool.fromJson(Map<String, dynamic> json) => _$ToolFromJson(json);

@override final  String id;
@override final  String code;
@override final  String name;
@override final  String category;
@override final  String description;
@override final  String brand;
@override final  String model;
@override final  int rate;
@override final  int deposit;
@override final  Condition condition;
@override final  Availability status;
@override final  String notes;

/// Create a copy of Tool
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToolCopyWith<_Tool> get copyWith => __$ToolCopyWithImpl<_Tool>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ToolToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Tool&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.model, model) || other.model == model)&&(identical(other.rate, rate) || other.rate == rate)&&(identical(other.deposit, deposit) || other.deposit == deposit)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.status, status) || other.status == status)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,code,name,category,description,brand,model,rate,deposit,condition,status,notes);
}

@override
String toString() {
    return 'Tool(id: $id, code: $code, name: $name, category: $category, description: $description, brand: $brand, model: $model, rate: $rate, deposit: $deposit, condition: $condition, status: $status, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$ToolCopyWith<$Res> implements $ToolCopyWith<$Res> {
  factory _$ToolCopyWith(_Tool value, $Res Function(_Tool) _then) = __$ToolCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String name, String category, String description, String brand, String model, int rate, int deposit, Condition condition, Availability status, String notes
});




}
/// @nodoc
class __$ToolCopyWithImpl<$Res>
    implements _$ToolCopyWith<$Res> {
  __$ToolCopyWithImpl(this._self, this._then);

  final _Tool _self;
  final $Res Function(_Tool) _then;

/// Create a copy of Tool
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? name = null,Object? category = null,Object? description = null,Object? brand = null,Object? model = null,Object? rate = null,Object? deposit = null,Object? condition = null,Object? status = null,Object? notes = null,}) {
  return _then(_Tool(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as int,deposit: null == deposit ? _self.deposit : deposit // ignore: cast_nullable_to_non_nullable
as int,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as Condition,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as Availability,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Customer {

 String get id; String get name; String get phone; String get secondary; String get nic; String get address; String get notes; bool get archived;
/// Create a copy of Customer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerCopyWith<Customer> get copyWith => _$CustomerCopyWithImpl<Customer>(this as Customer, _$identity);

  /// Serializes this Customer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Customer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Customer&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.secondary, _this.secondary) || other.secondary == _this.secondary)&&(identical(other.nic, _this.nic) || other.nic == _this.nic)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.archived, _this.archived) || other.archived == _this.archived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Customer;
  return Object.hash(runtimeType,_this.id,_this.name,_this.phone,_this.secondary,_this.nic,_this.address,_this.notes,_this.archived);
}

@override
String toString() {
  final _this = this as Customer;
  return 'Customer(id: ${_this.id}, name: ${_this.name}, phone: ${_this.phone}, secondary: ${_this.secondary}, nic: ${_this.nic}, address: ${_this.address}, notes: ${_this.notes}, archived: ${_this.archived})';
}


}

/// @nodoc
abstract mixin class $CustomerCopyWith<$Res>  {
  factory $CustomerCopyWith(Customer value, $Res Function(Customer) _then) = _$CustomerCopyWithImpl;
@useResult
$Res call({
 String id, String name, String phone, String secondary, String nic, String address, String notes, bool archived
});




}
/// @nodoc
class _$CustomerCopyWithImpl<$Res>
    implements $CustomerCopyWith<$Res> {
  _$CustomerCopyWithImpl(this._self, this._then);

  final Customer _self;
  final $Res Function(Customer) _then;

/// Create a copy of Customer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? phone = null,Object? secondary = null,Object? nic = null,Object? address = null,Object? notes = null,Object? archived = null,}) {
  return _then(Customer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,secondary: null == secondary ? _self.secondary : secondary // ignore: cast_nullable_to_non_nullable
as String,nic: null == nic ? _self.nic : nic // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Customer].
extension CustomerPatterns on Customer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Customer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Customer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Customer value)  $default,){
final _that = this;
switch (_that) {
case _Customer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Customer value)?  $default,){
final _that = this;
switch (_that) {
case _Customer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String phone,  String secondary,  String nic,  String address,  String notes,  bool archived)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Customer() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.secondary,_that.nic,_that.address,_that.notes,_that.archived);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String phone,  String secondary,  String nic,  String address,  String notes,  bool archived)  $default,) {final _that = this;
switch (_that) {
case _Customer():
return $default(_that.id,_that.name,_that.phone,_that.secondary,_that.nic,_that.address,_that.notes,_that.archived);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String phone,  String secondary,  String nic,  String address,  String notes,  bool archived)?  $default,) {final _that = this;
switch (_that) {
case _Customer() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.secondary,_that.nic,_that.address,_that.notes,_that.archived);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Customer implements Customer {
  const _Customer({required this.id, required this.name, required this.phone, required this.secondary, required this.nic, required this.address, required this.notes, required this.archived});
  factory _Customer.fromJson(Map<String, dynamic> json) => _$CustomerFromJson(json);

@override final  String id;
@override final  String name;
@override final  String phone;
@override final  String secondary;
@override final  String nic;
@override final  String address;
@override final  String notes;
@override final  bool archived;

/// Create a copy of Customer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerCopyWith<_Customer> get copyWith => __$CustomerCopyWithImpl<_Customer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Customer&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.secondary, secondary) || other.secondary == secondary)&&(identical(other.nic, nic) || other.nic == nic)&&(identical(other.address, address) || other.address == address)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.archived, archived) || other.archived == archived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,phone,secondary,nic,address,notes,archived);
}

@override
String toString() {
    return 'Customer(id: $id, name: $name, phone: $phone, secondary: $secondary, nic: $nic, address: $address, notes: $notes, archived: $archived)';
}


}

/// @nodoc
abstract mixin class _$CustomerCopyWith<$Res> implements $CustomerCopyWith<$Res> {
  factory _$CustomerCopyWith(_Customer value, $Res Function(_Customer) _then) = __$CustomerCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String phone, String secondary, String nic, String address, String notes, bool archived
});




}
/// @nodoc
class __$CustomerCopyWithImpl<$Res>
    implements _$CustomerCopyWith<$Res> {
  __$CustomerCopyWithImpl(this._self, this._then);

  final _Customer _self;
  final $Res Function(_Customer) _then;

/// Create a copy of Customer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? phone = null,Object? secondary = null,Object? nic = null,Object? address = null,Object? notes = null,Object? archived = null,}) {
  return _then(_Customer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,secondary: null == secondary ? _self.secondary : secondary // ignore: cast_nullable_to_non_nullable
as String,nic: null == nic ? _self.nic : nic // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$RentalItem {

 String get tool; String get label; int get rate; DateTime? get returned; Condition? get condition; int get damage;
/// Create a copy of RentalItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RentalItemCopyWith<RentalItem> get copyWith => _$RentalItemCopyWithImpl<RentalItem>(this as RentalItem, _$identity);

  /// Serializes this RentalItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RentalItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RentalItem&&(identical(other.tool, _this.tool) || other.tool == _this.tool)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.rate, _this.rate) || other.rate == _this.rate)&&(identical(other.returned, _this.returned) || other.returned == _this.returned)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.damage, _this.damage) || other.damage == _this.damage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RentalItem;
  return Object.hash(runtimeType,_this.tool,_this.label,_this.rate,_this.returned,_this.condition,_this.damage);
}

@override
String toString() {
  final _this = this as RentalItem;
  return 'RentalItem(tool: ${_this.tool}, label: ${_this.label}, rate: ${_this.rate}, returned: ${_this.returned}, condition: ${_this.condition}, damage: ${_this.damage})';
}


}

/// @nodoc
abstract mixin class $RentalItemCopyWith<$Res>  {
  factory $RentalItemCopyWith(RentalItem value, $Res Function(RentalItem) _then) = _$RentalItemCopyWithImpl;
@useResult
$Res call({
 String tool, String label, int rate, DateTime? returned, Condition? condition, int damage
});




}
/// @nodoc
class _$RentalItemCopyWithImpl<$Res>
    implements $RentalItemCopyWith<$Res> {
  _$RentalItemCopyWithImpl(this._self, this._then);

  final RentalItem _self;
  final $Res Function(RentalItem) _then;

/// Create a copy of RentalItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tool = null,Object? label = null,Object? rate = null,Object? returned = freezed,Object? condition = freezed,Object? damage = null,}) {
  return _then(RentalItem(
tool: null == tool ? _self.tool : tool // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as int,returned: freezed == returned ? _self.returned : returned // ignore: cast_nullable_to_non_nullable
as DateTime?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as Condition?,damage: null == damage ? _self.damage : damage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RentalItem].
extension RentalItemPatterns on RentalItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RentalItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RentalItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RentalItem value)  $default,){
final _that = this;
switch (_that) {
case _RentalItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RentalItem value)?  $default,){
final _that = this;
switch (_that) {
case _RentalItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String tool,  String label,  int rate,  DateTime? returned,  Condition? condition,  int damage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RentalItem() when $default != null:
return $default(_that.tool,_that.label,_that.rate,_that.returned,_that.condition,_that.damage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String tool,  String label,  int rate,  DateTime? returned,  Condition? condition,  int damage)  $default,) {final _that = this;
switch (_that) {
case _RentalItem():
return $default(_that.tool,_that.label,_that.rate,_that.returned,_that.condition,_that.damage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String tool,  String label,  int rate,  DateTime? returned,  Condition? condition,  int damage)?  $default,) {final _that = this;
switch (_that) {
case _RentalItem() when $default != null:
return $default(_that.tool,_that.label,_that.rate,_that.returned,_that.condition,_that.damage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RentalItem implements RentalItem {
  const _RentalItem({required this.tool, required this.label, required this.rate, required this.returned, required this.condition, required this.damage});
  factory _RentalItem.fromJson(Map<String, dynamic> json) => _$RentalItemFromJson(json);

@override final  String tool;
@override final  String label;
@override final  int rate;
@override final  DateTime? returned;
@override final  Condition? condition;
@override final  int damage;

/// Create a copy of RentalItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RentalItemCopyWith<_RentalItem> get copyWith => __$RentalItemCopyWithImpl<_RentalItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RentalItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RentalItem&&(identical(other.tool, tool) || other.tool == tool)&&(identical(other.label, label) || other.label == label)&&(identical(other.rate, rate) || other.rate == rate)&&(identical(other.returned, returned) || other.returned == returned)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.damage, damage) || other.damage == damage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tool,label,rate,returned,condition,damage);
}

@override
String toString() {
    return 'RentalItem(tool: $tool, label: $label, rate: $rate, returned: $returned, condition: $condition, damage: $damage)';
}


}

/// @nodoc
abstract mixin class _$RentalItemCopyWith<$Res> implements $RentalItemCopyWith<$Res> {
  factory _$RentalItemCopyWith(_RentalItem value, $Res Function(_RentalItem) _then) = __$RentalItemCopyWithImpl;
@override @useResult
$Res call({
 String tool, String label, int rate, DateTime? returned, Condition? condition, int damage
});




}
/// @nodoc
class __$RentalItemCopyWithImpl<$Res>
    implements _$RentalItemCopyWith<$Res> {
  __$RentalItemCopyWithImpl(this._self, this._then);

  final _RentalItem _self;
  final $Res Function(_RentalItem) _then;

/// Create a copy of RentalItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tool = null,Object? label = null,Object? rate = null,Object? returned = freezed,Object? condition = freezed,Object? damage = null,}) {
  return _then(_RentalItem(
tool: null == tool ? _self.tool : tool // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as int,returned: freezed == returned ? _self.returned : returned // ignore: cast_nullable_to_non_nullable
as DateTime?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as Condition?,damage: null == damage ? _self.damage : damage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Rental {

 String get id; String get customer; DateTime get start; DateTime get due; List<RentalItem> get items; int get discount; int get minimum; String get notes; bool get cancelled;
/// Create a copy of Rental
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RentalCopyWith<Rental> get copyWith => _$RentalCopyWithImpl<Rental>(this as Rental, _$identity);

  /// Serializes this Rental to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Rental;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Rental&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.customer, _this.customer) || other.customer == _this.customer)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.due, _this.due) || other.due == _this.due)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.discount, _this.discount) || other.discount == _this.discount)&&(identical(other.minimum, _this.minimum) || other.minimum == _this.minimum)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.cancelled, _this.cancelled) || other.cancelled == _this.cancelled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Rental;
  return Object.hash(runtimeType,_this.id,_this.customer,_this.start,_this.due,const DeepCollectionEquality().hash(_this.items),_this.discount,_this.minimum,_this.notes,_this.cancelled);
}

@override
String toString() {
  final _this = this as Rental;
  return 'Rental(id: ${_this.id}, customer: ${_this.customer}, start: ${_this.start}, due: ${_this.due}, items: ${_this.items}, discount: ${_this.discount}, minimum: ${_this.minimum}, notes: ${_this.notes}, cancelled: ${_this.cancelled})';
}


}

/// @nodoc
abstract mixin class $RentalCopyWith<$Res>  {
  factory $RentalCopyWith(Rental value, $Res Function(Rental) _then) = _$RentalCopyWithImpl;
@useResult
$Res call({
 String id, String customer, DateTime start, DateTime due, List<RentalItem> items, int discount, int minimum, String notes, bool cancelled
});




}
/// @nodoc
class _$RentalCopyWithImpl<$Res>
    implements $RentalCopyWith<$Res> {
  _$RentalCopyWithImpl(this._self, this._then);

  final Rental _self;
  final $Res Function(Rental) _then;

/// Create a copy of Rental
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? customer = null,Object? start = null,Object? due = null,Object? items = null,Object? discount = null,Object? minimum = null,Object? notes = null,Object? cancelled = null,}) {
  return _then(Rental(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,customer: null == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as String,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,due: null == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as DateTime,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<RentalItem>,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as int,minimum: null == minimum ? _self.minimum : minimum // ignore: cast_nullable_to_non_nullable
as int,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Rental].
extension RentalPatterns on Rental {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Rental value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Rental() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Rental value)  $default,){
final _that = this;
switch (_that) {
case _Rental():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Rental value)?  $default,){
final _that = this;
switch (_that) {
case _Rental() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String customer,  DateTime start,  DateTime due,  List<RentalItem> items,  int discount,  int minimum,  String notes,  bool cancelled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Rental() when $default != null:
return $default(_that.id,_that.customer,_that.start,_that.due,_that.items,_that.discount,_that.minimum,_that.notes,_that.cancelled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String customer,  DateTime start,  DateTime due,  List<RentalItem> items,  int discount,  int minimum,  String notes,  bool cancelled)  $default,) {final _that = this;
switch (_that) {
case _Rental():
return $default(_that.id,_that.customer,_that.start,_that.due,_that.items,_that.discount,_that.minimum,_that.notes,_that.cancelled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String customer,  DateTime start,  DateTime due,  List<RentalItem> items,  int discount,  int minimum,  String notes,  bool cancelled)?  $default,) {final _that = this;
switch (_that) {
case _Rental() when $default != null:
return $default(_that.id,_that.customer,_that.start,_that.due,_that.items,_that.discount,_that.minimum,_that.notes,_that.cancelled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Rental implements Rental {
  const _Rental({required this.id, required this.customer, required this.start, required this.due, required  List<RentalItem> items, required this.discount, required this.minimum, required this.notes, required this.cancelled}): _items = items;
  factory _Rental.fromJson(Map<String, dynamic> json) => _$RentalFromJson(json);

@override final  String id;
@override final  String customer;
@override final  DateTime start;
@override final  DateTime due;
 final  List<RentalItem> _items;
@override List<RentalItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int discount;
@override final  int minimum;
@override final  String notes;
@override final  bool cancelled;

/// Create a copy of Rental
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RentalCopyWith<_Rental> get copyWith => __$RentalCopyWithImpl<_Rental>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RentalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Rental&&(identical(other.id, id) || other.id == id)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.start, start) || other.start == start)&&(identical(other.due, due) || other.due == due)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.minimum, minimum) || other.minimum == minimum)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.cancelled, cancelled) || other.cancelled == cancelled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,customer,start,due,const DeepCollectionEquality().hash(_items),discount,minimum,notes,cancelled);
}

@override
String toString() {
    return 'Rental(id: $id, customer: $customer, start: $start, due: $due, items: $items, discount: $discount, minimum: $minimum, notes: $notes, cancelled: $cancelled)';
}


}

/// @nodoc
abstract mixin class _$RentalCopyWith<$Res> implements $RentalCopyWith<$Res> {
  factory _$RentalCopyWith(_Rental value, $Res Function(_Rental) _then) = __$RentalCopyWithImpl;
@override @useResult
$Res call({
 String id, String customer, DateTime start, DateTime due, List<RentalItem> items, int discount, int minimum, String notes, bool cancelled
});




}
/// @nodoc
class __$RentalCopyWithImpl<$Res>
    implements _$RentalCopyWith<$Res> {
  __$RentalCopyWithImpl(this._self, this._then);

  final _Rental _self;
  final $Res Function(_Rental) _then;

/// Create a copy of Rental
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? customer = null,Object? start = null,Object? due = null,Object? items = null,Object? discount = null,Object? minimum = null,Object? notes = null,Object? cancelled = null,}) {
  return _then(_Rental(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,customer: null == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as String,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,due: null == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as DateTime,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<RentalItem>,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as int,minimum: null == minimum ? _self.minimum : minimum // ignore: cast_nullable_to_non_nullable
as int,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Payment {

 String get id; String get rental; DateTime get date; int get amount; Method get method;
/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentCopyWith<Payment> get copyWith => _$PaymentCopyWithImpl<Payment>(this as Payment, _$identity);

  /// Serializes this Payment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Payment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Payment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.rental, _this.rental) || other.rental == _this.rental)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.method, _this.method) || other.method == _this.method));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Payment;
  return Object.hash(runtimeType,_this.id,_this.rental,_this.date,_this.amount,_this.method);
}

@override
String toString() {
  final _this = this as Payment;
  return 'Payment(id: ${_this.id}, rental: ${_this.rental}, date: ${_this.date}, amount: ${_this.amount}, method: ${_this.method})';
}


}

/// @nodoc
abstract mixin class $PaymentCopyWith<$Res>  {
  factory $PaymentCopyWith(Payment value, $Res Function(Payment) _then) = _$PaymentCopyWithImpl;
@useResult
$Res call({
 String id, String rental, DateTime date, int amount, Method method
});




}
/// @nodoc
class _$PaymentCopyWithImpl<$Res>
    implements $PaymentCopyWith<$Res> {
  _$PaymentCopyWithImpl(this._self, this._then);

  final Payment _self;
  final $Res Function(Payment) _then;

/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? rental = null,Object? date = null,Object? amount = null,Object? method = null,}) {
  return _then(Payment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rental: null == rental ? _self.rental : rental // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as Method,
  ));
}

}


/// Adds pattern-matching-related methods to [Payment].
extension PaymentPatterns on Payment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Payment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Payment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Payment value)  $default,){
final _that = this;
switch (_that) {
case _Payment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Payment value)?  $default,){
final _that = this;
switch (_that) {
case _Payment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String rental,  DateTime date,  int amount,  Method method)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Payment() when $default != null:
return $default(_that.id,_that.rental,_that.date,_that.amount,_that.method);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String rental,  DateTime date,  int amount,  Method method)  $default,) {final _that = this;
switch (_that) {
case _Payment():
return $default(_that.id,_that.rental,_that.date,_that.amount,_that.method);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String rental,  DateTime date,  int amount,  Method method)?  $default,) {final _that = this;
switch (_that) {
case _Payment() when $default != null:
return $default(_that.id,_that.rental,_that.date,_that.amount,_that.method);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Payment implements Payment {
  const _Payment({required this.id, required this.rental, required this.date, required this.amount, required this.method});
  factory _Payment.fromJson(Map<String, dynamic> json) => _$PaymentFromJson(json);

@override final  String id;
@override final  String rental;
@override final  DateTime date;
@override final  int amount;
@override final  Method method;

/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentCopyWith<_Payment> get copyWith => __$PaymentCopyWithImpl<_Payment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Payment&&(identical(other.id, id) || other.id == id)&&(identical(other.rental, rental) || other.rental == rental)&&(identical(other.date, date) || other.date == date)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.method, method) || other.method == method));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,rental,date,amount,method);
}

@override
String toString() {
    return 'Payment(id: $id, rental: $rental, date: $date, amount: $amount, method: $method)';
}


}

/// @nodoc
abstract mixin class _$PaymentCopyWith<$Res> implements $PaymentCopyWith<$Res> {
  factory _$PaymentCopyWith(_Payment value, $Res Function(_Payment) _then) = __$PaymentCopyWithImpl;
@override @useResult
$Res call({
 String id, String rental, DateTime date, int amount, Method method
});




}
/// @nodoc
class __$PaymentCopyWithImpl<$Res>
    implements _$PaymentCopyWith<$Res> {
  __$PaymentCopyWithImpl(this._self, this._then);

  final _Payment _self;
  final $Res Function(_Payment) _then;

/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? rental = null,Object? date = null,Object? amount = null,Object? method = null,}) {
  return _then(_Payment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rental: null == rental ? _self.rental : rental // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as Method,
  ));
}


}


/// @nodoc
mixin _$DepositTransaction {

 String get id; String get rental; DateTime get date; int get amount; Movement get kind; Method get method;
/// Create a copy of DepositTransaction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DepositTransactionCopyWith<DepositTransaction> get copyWith => _$DepositTransactionCopyWithImpl<DepositTransaction>(this as DepositTransaction, _$identity);

  /// Serializes this DepositTransaction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DepositTransaction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DepositTransaction&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.rental, _this.rental) || other.rental == _this.rental)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.method, _this.method) || other.method == _this.method));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DepositTransaction;
  return Object.hash(runtimeType,_this.id,_this.rental,_this.date,_this.amount,_this.kind,_this.method);
}

@override
String toString() {
  final _this = this as DepositTransaction;
  return 'DepositTransaction(id: ${_this.id}, rental: ${_this.rental}, date: ${_this.date}, amount: ${_this.amount}, kind: ${_this.kind}, method: ${_this.method})';
}


}

/// @nodoc
abstract mixin class $DepositTransactionCopyWith<$Res>  {
  factory $DepositTransactionCopyWith(DepositTransaction value, $Res Function(DepositTransaction) _then) = _$DepositTransactionCopyWithImpl;
@useResult
$Res call({
 String id, String rental, DateTime date, int amount, Movement kind, Method method
});




}
/// @nodoc
class _$DepositTransactionCopyWithImpl<$Res>
    implements $DepositTransactionCopyWith<$Res> {
  _$DepositTransactionCopyWithImpl(this._self, this._then);

  final DepositTransaction _self;
  final $Res Function(DepositTransaction) _then;

/// Create a copy of DepositTransaction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? rental = null,Object? date = null,Object? amount = null,Object? kind = null,Object? method = null,}) {
  return _then(DepositTransaction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rental: null == rental ? _self.rental : rental // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as Movement,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as Method,
  ));
}

}


/// Adds pattern-matching-related methods to [DepositTransaction].
extension DepositTransactionPatterns on DepositTransaction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DepositTransaction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DepositTransaction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DepositTransaction value)  $default,){
final _that = this;
switch (_that) {
case _DepositTransaction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DepositTransaction value)?  $default,){
final _that = this;
switch (_that) {
case _DepositTransaction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String rental,  DateTime date,  int amount,  Movement kind,  Method method)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DepositTransaction() when $default != null:
return $default(_that.id,_that.rental,_that.date,_that.amount,_that.kind,_that.method);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String rental,  DateTime date,  int amount,  Movement kind,  Method method)  $default,) {final _that = this;
switch (_that) {
case _DepositTransaction():
return $default(_that.id,_that.rental,_that.date,_that.amount,_that.kind,_that.method);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String rental,  DateTime date,  int amount,  Movement kind,  Method method)?  $default,) {final _that = this;
switch (_that) {
case _DepositTransaction() when $default != null:
return $default(_that.id,_that.rental,_that.date,_that.amount,_that.kind,_that.method);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DepositTransaction implements DepositTransaction {
  const _DepositTransaction({required this.id, required this.rental, required this.date, required this.amount, required this.kind, required this.method});
  factory _DepositTransaction.fromJson(Map<String, dynamic> json) => _$DepositTransactionFromJson(json);

@override final  String id;
@override final  String rental;
@override final  DateTime date;
@override final  int amount;
@override final  Movement kind;
@override final  Method method;

/// Create a copy of DepositTransaction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DepositTransactionCopyWith<_DepositTransaction> get copyWith => __$DepositTransactionCopyWithImpl<_DepositTransaction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DepositTransactionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DepositTransaction&&(identical(other.id, id) || other.id == id)&&(identical(other.rental, rental) || other.rental == rental)&&(identical(other.date, date) || other.date == date)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.method, method) || other.method == method));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,rental,date,amount,kind,method);
}

@override
String toString() {
    return 'DepositTransaction(id: $id, rental: $rental, date: $date, amount: $amount, kind: $kind, method: $method)';
}


}

/// @nodoc
abstract mixin class _$DepositTransactionCopyWith<$Res> implements $DepositTransactionCopyWith<$Res> {
  factory _$DepositTransactionCopyWith(_DepositTransaction value, $Res Function(_DepositTransaction) _then) = __$DepositTransactionCopyWithImpl;
@override @useResult
$Res call({
 String id, String rental, DateTime date, int amount, Movement kind, Method method
});




}
/// @nodoc
class __$DepositTransactionCopyWithImpl<$Res>
    implements _$DepositTransactionCopyWith<$Res> {
  __$DepositTransactionCopyWithImpl(this._self, this._then);

  final _DepositTransaction _self;
  final $Res Function(_DepositTransaction) _then;

/// Create a copy of DepositTransaction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? rental = null,Object? date = null,Object? amount = null,Object? kind = null,Object? method = null,}) {
  return _then(_DepositTransaction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rental: null == rental ? _self.rental : rental // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as Movement,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as Method,
  ));
}


}


/// @nodoc
mixin _$MaintenanceRecord {

 String get id; String get tool; String get reason; DateTime get start; DateTime? get end; int get cost;
/// Create a copy of MaintenanceRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaintenanceRecordCopyWith<MaintenanceRecord> get copyWith => _$MaintenanceRecordCopyWithImpl<MaintenanceRecord>(this as MaintenanceRecord, _$identity);

  /// Serializes this MaintenanceRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MaintenanceRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaintenanceRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tool, _this.tool) || other.tool == _this.tool)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.cost, _this.cost) || other.cost == _this.cost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MaintenanceRecord;
  return Object.hash(runtimeType,_this.id,_this.tool,_this.reason,_this.start,_this.end,_this.cost);
}

@override
String toString() {
  final _this = this as MaintenanceRecord;
  return 'MaintenanceRecord(id: ${_this.id}, tool: ${_this.tool}, reason: ${_this.reason}, start: ${_this.start}, end: ${_this.end}, cost: ${_this.cost})';
}


}

/// @nodoc
abstract mixin class $MaintenanceRecordCopyWith<$Res>  {
  factory $MaintenanceRecordCopyWith(MaintenanceRecord value, $Res Function(MaintenanceRecord) _then) = _$MaintenanceRecordCopyWithImpl;
@useResult
$Res call({
 String id, String tool, String reason, DateTime start, DateTime? end, int cost
});




}
/// @nodoc
class _$MaintenanceRecordCopyWithImpl<$Res>
    implements $MaintenanceRecordCopyWith<$Res> {
  _$MaintenanceRecordCopyWithImpl(this._self, this._then);

  final MaintenanceRecord _self;
  final $Res Function(MaintenanceRecord) _then;

/// Create a copy of MaintenanceRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tool = null,Object? reason = null,Object? start = null,Object? end = freezed,Object? cost = null,}) {
  return _then(MaintenanceRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tool: null == tool ? _self.tool : tool // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime?,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MaintenanceRecord].
extension MaintenanceRecordPatterns on MaintenanceRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaintenanceRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaintenanceRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaintenanceRecord value)  $default,){
final _that = this;
switch (_that) {
case _MaintenanceRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaintenanceRecord value)?  $default,){
final _that = this;
switch (_that) {
case _MaintenanceRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tool,  String reason,  DateTime start,  DateTime? end,  int cost)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaintenanceRecord() when $default != null:
return $default(_that.id,_that.tool,_that.reason,_that.start,_that.end,_that.cost);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tool,  String reason,  DateTime start,  DateTime? end,  int cost)  $default,) {final _that = this;
switch (_that) {
case _MaintenanceRecord():
return $default(_that.id,_that.tool,_that.reason,_that.start,_that.end,_that.cost);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tool,  String reason,  DateTime start,  DateTime? end,  int cost)?  $default,) {final _that = this;
switch (_that) {
case _MaintenanceRecord() when $default != null:
return $default(_that.id,_that.tool,_that.reason,_that.start,_that.end,_that.cost);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaintenanceRecord implements MaintenanceRecord {
  const _MaintenanceRecord({required this.id, required this.tool, required this.reason, required this.start, required this.end, required this.cost});
  factory _MaintenanceRecord.fromJson(Map<String, dynamic> json) => _$MaintenanceRecordFromJson(json);

@override final  String id;
@override final  String tool;
@override final  String reason;
@override final  DateTime start;
@override final  DateTime? end;
@override final  int cost;

/// Create a copy of MaintenanceRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaintenanceRecordCopyWith<_MaintenanceRecord> get copyWith => __$MaintenanceRecordCopyWithImpl<_MaintenanceRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaintenanceRecordToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaintenanceRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.tool, tool) || other.tool == tool)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.cost, cost) || other.cost == cost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,tool,reason,start,end,cost);
}

@override
String toString() {
    return 'MaintenanceRecord(id: $id, tool: $tool, reason: $reason, start: $start, end: $end, cost: $cost)';
}


}

/// @nodoc
abstract mixin class _$MaintenanceRecordCopyWith<$Res> implements $MaintenanceRecordCopyWith<$Res> {
  factory _$MaintenanceRecordCopyWith(_MaintenanceRecord value, $Res Function(_MaintenanceRecord) _then) = __$MaintenanceRecordCopyWithImpl;
@override @useResult
$Res call({
 String id, String tool, String reason, DateTime start, DateTime? end, int cost
});




}
/// @nodoc
class __$MaintenanceRecordCopyWithImpl<$Res>
    implements _$MaintenanceRecordCopyWith<$Res> {
  __$MaintenanceRecordCopyWithImpl(this._self, this._then);

  final _MaintenanceRecord _self;
  final $Res Function(_MaintenanceRecord) _then;

/// Create a copy of MaintenanceRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tool = null,Object? reason = null,Object? start = null,Object? end = freezed,Object? cost = null,}) {
  return _then(_MaintenanceRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tool: null == tool ? _self.tool : tool // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime?,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Ledger {

 BusinessSettings get settings; List<Category> get categories; List<Tool> get tools; List<Customer> get customers; List<Rental> get rentals; List<Payment> get payments; List<DepositTransaction> get deposits; List<MaintenanceRecord> get service;
/// Create a copy of Ledger
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LedgerCopyWith<Ledger> get copyWith => _$LedgerCopyWithImpl<Ledger>(this as Ledger, _$identity);

  /// Serializes this Ledger to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Ledger;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Ledger&&(identical(other.settings, _this.settings) || other.settings == _this.settings)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&const DeepCollectionEquality().equals(other.tools, _this.tools)&&const DeepCollectionEquality().equals(other.customers, _this.customers)&&const DeepCollectionEquality().equals(other.rentals, _this.rentals)&&const DeepCollectionEquality().equals(other.payments, _this.payments)&&const DeepCollectionEquality().equals(other.deposits, _this.deposits)&&const DeepCollectionEquality().equals(other.service, _this.service));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Ledger;
  return Object.hash(runtimeType,_this.settings,const DeepCollectionEquality().hash(_this.categories),const DeepCollectionEquality().hash(_this.tools),const DeepCollectionEquality().hash(_this.customers),const DeepCollectionEquality().hash(_this.rentals),const DeepCollectionEquality().hash(_this.payments),const DeepCollectionEquality().hash(_this.deposits),const DeepCollectionEquality().hash(_this.service));
}

@override
String toString() {
  final _this = this as Ledger;
  return 'Ledger(settings: ${_this.settings}, categories: ${_this.categories}, tools: ${_this.tools}, customers: ${_this.customers}, rentals: ${_this.rentals}, payments: ${_this.payments}, deposits: ${_this.deposits}, service: ${_this.service})';
}


}

/// @nodoc
abstract mixin class $LedgerCopyWith<$Res>  {
  factory $LedgerCopyWith(Ledger value, $Res Function(Ledger) _then) = _$LedgerCopyWithImpl;
@useResult
$Res call({
 BusinessSettings settings, List<Category> categories, List<Tool> tools, List<Customer> customers, List<Rental> rentals, List<Payment> payments, List<DepositTransaction> deposits, List<MaintenanceRecord> service
});


$BusinessSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$LedgerCopyWithImpl<$Res>
    implements $LedgerCopyWith<$Res> {
  _$LedgerCopyWithImpl(this._self, this._then);

  final Ledger _self;
  final $Res Function(Ledger) _then;

/// Create a copy of Ledger
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? settings = null,Object? categories = null,Object? tools = null,Object? customers = null,Object? rentals = null,Object? payments = null,Object? deposits = null,Object? service = null,}) {
  return _then(Ledger(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as BusinessSettings,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,tools: null == tools ? _self.tools : tools // ignore: cast_nullable_to_non_nullable
as List<Tool>,customers: null == customers ? _self.customers : customers // ignore: cast_nullable_to_non_nullable
as List<Customer>,rentals: null == rentals ? _self.rentals : rentals // ignore: cast_nullable_to_non_nullable
as List<Rental>,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as List<Payment>,deposits: null == deposits ? _self.deposits : deposits // ignore: cast_nullable_to_non_nullable
as List<DepositTransaction>,service: null == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as List<MaintenanceRecord>,
  ));
}
/// Create a copy of Ledger
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BusinessSettingsCopyWith<$Res> get settings {
  
  return $BusinessSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [Ledger].
extension LedgerPatterns on Ledger {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Ledger value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Ledger() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Ledger value)  $default,){
final _that = this;
switch (_that) {
case _Ledger():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Ledger value)?  $default,){
final _that = this;
switch (_that) {
case _Ledger() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BusinessSettings settings,  List<Category> categories,  List<Tool> tools,  List<Customer> customers,  List<Rental> rentals,  List<Payment> payments,  List<DepositTransaction> deposits,  List<MaintenanceRecord> service)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Ledger() when $default != null:
return $default(_that.settings,_that.categories,_that.tools,_that.customers,_that.rentals,_that.payments,_that.deposits,_that.service);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BusinessSettings settings,  List<Category> categories,  List<Tool> tools,  List<Customer> customers,  List<Rental> rentals,  List<Payment> payments,  List<DepositTransaction> deposits,  List<MaintenanceRecord> service)  $default,) {final _that = this;
switch (_that) {
case _Ledger():
return $default(_that.settings,_that.categories,_that.tools,_that.customers,_that.rentals,_that.payments,_that.deposits,_that.service);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BusinessSettings settings,  List<Category> categories,  List<Tool> tools,  List<Customer> customers,  List<Rental> rentals,  List<Payment> payments,  List<DepositTransaction> deposits,  List<MaintenanceRecord> service)?  $default,) {final _that = this;
switch (_that) {
case _Ledger() when $default != null:
return $default(_that.settings,_that.categories,_that.tools,_that.customers,_that.rentals,_that.payments,_that.deposits,_that.service);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Ledger implements Ledger {
  const _Ledger({required this.settings, required  List<Category> categories, required  List<Tool> tools, required  List<Customer> customers, required  List<Rental> rentals, required  List<Payment> payments, required  List<DepositTransaction> deposits, required  List<MaintenanceRecord> service}): _categories = categories,_tools = tools,_customers = customers,_rentals = rentals,_payments = payments,_deposits = deposits,_service = service;
  factory _Ledger.fromJson(Map<String, dynamic> json) => _$LedgerFromJson(json);

@override final  BusinessSettings settings;
 final  List<Category> _categories;
@override List<Category> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

 final  List<Tool> _tools;
@override List<Tool> get tools {
  if (_tools is EqualUnmodifiableListView) return _tools;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tools);
}

 final  List<Customer> _customers;
@override List<Customer> get customers {
  if (_customers is EqualUnmodifiableListView) return _customers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customers);
}

 final  List<Rental> _rentals;
@override List<Rental> get rentals {
  if (_rentals is EqualUnmodifiableListView) return _rentals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rentals);
}

 final  List<Payment> _payments;
@override List<Payment> get payments {
  if (_payments is EqualUnmodifiableListView) return _payments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_payments);
}

 final  List<DepositTransaction> _deposits;
@override List<DepositTransaction> get deposits {
  if (_deposits is EqualUnmodifiableListView) return _deposits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_deposits);
}

 final  List<MaintenanceRecord> _service;
@override List<MaintenanceRecord> get service {
  if (_service is EqualUnmodifiableListView) return _service;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_service);
}


/// Create a copy of Ledger
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LedgerCopyWith<_Ledger> get copyWith => __$LedgerCopyWithImpl<_Ledger>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LedgerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ledger&&(identical(other.settings, settings) || other.settings == settings)&&const DeepCollectionEquality().equals(other.categories, _categories)&&const DeepCollectionEquality().equals(other.tools, _tools)&&const DeepCollectionEquality().equals(other.customers, _customers)&&const DeepCollectionEquality().equals(other.rentals, _rentals)&&const DeepCollectionEquality().equals(other.payments, _payments)&&const DeepCollectionEquality().equals(other.deposits, _deposits)&&const DeepCollectionEquality().equals(other.service, _service));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,settings,const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_tools),const DeepCollectionEquality().hash(_customers),const DeepCollectionEquality().hash(_rentals),const DeepCollectionEquality().hash(_payments),const DeepCollectionEquality().hash(_deposits),const DeepCollectionEquality().hash(_service));
}

@override
String toString() {
    return 'Ledger(settings: $settings, categories: $categories, tools: $tools, customers: $customers, rentals: $rentals, payments: $payments, deposits: $deposits, service: $service)';
}


}

/// @nodoc
abstract mixin class _$LedgerCopyWith<$Res> implements $LedgerCopyWith<$Res> {
  factory _$LedgerCopyWith(_Ledger value, $Res Function(_Ledger) _then) = __$LedgerCopyWithImpl;
@override @useResult
$Res call({
 BusinessSettings settings, List<Category> categories, List<Tool> tools, List<Customer> customers, List<Rental> rentals, List<Payment> payments, List<DepositTransaction> deposits, List<MaintenanceRecord> service
});


@override $BusinessSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class __$LedgerCopyWithImpl<$Res>
    implements _$LedgerCopyWith<$Res> {
  __$LedgerCopyWithImpl(this._self, this._then);

  final _Ledger _self;
  final $Res Function(_Ledger) _then;

/// Create a copy of Ledger
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? settings = null,Object? categories = null,Object? tools = null,Object? customers = null,Object? rentals = null,Object? payments = null,Object? deposits = null,Object? service = null,}) {
  return _then(_Ledger(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as BusinessSettings,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,tools: null == tools ? _self._tools : tools // ignore: cast_nullable_to_non_nullable
as List<Tool>,customers: null == customers ? _self._customers : customers // ignore: cast_nullable_to_non_nullable
as List<Customer>,rentals: null == rentals ? _self._rentals : rentals // ignore: cast_nullable_to_non_nullable
as List<Rental>,payments: null == payments ? _self._payments : payments // ignore: cast_nullable_to_non_nullable
as List<Payment>,deposits: null == deposits ? _self._deposits : deposits // ignore: cast_nullable_to_non_nullable
as List<DepositTransaction>,service: null == service ? _self._service : service // ignore: cast_nullable_to_non_nullable
as List<MaintenanceRecord>,
  ));
}

/// Create a copy of Ledger
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BusinessSettingsCopyWith<$Res> get settings {
  
  return $BusinessSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

// dart format on
