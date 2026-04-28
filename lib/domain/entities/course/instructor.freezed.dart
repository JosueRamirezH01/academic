// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'instructor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Instructor _$InstructorFromJson(Map<String, dynamic> json) {
  return _Instructor.fromJson(json);
}

/// @nodoc
mixin _$Instructor {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  String? get image => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  List<String> get credentials => throw _privateConstructorUsedError;

  /// Serializes this Instructor to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Instructor
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InstructorCopyWith<Instructor> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InstructorCopyWith<$Res> {
  factory $InstructorCopyWith(
    Instructor value,
    $Res Function(Instructor) then,
  ) = _$InstructorCopyWithImpl<$Res, Instructor>;
  @useResult
  $Res call({
    int id,
    String name,
    String role,
    String? image,
    String? bio,
    List<String> credentials,
  });
}

/// @nodoc
class _$InstructorCopyWithImpl<$Res, $Val extends Instructor>
    implements $InstructorCopyWith<$Res> {
  _$InstructorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Instructor
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? role = null,
    Object? image = freezed,
    Object? bio = freezed,
    Object? credentials = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            image: freezed == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String?,
            bio: freezed == bio
                ? _value.bio
                : bio // ignore: cast_nullable_to_non_nullable
                      as String?,
            credentials: null == credentials
                ? _value.credentials
                : credentials // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$InstructorImplCopyWith<$Res>
    implements $InstructorCopyWith<$Res> {
  factory _$$InstructorImplCopyWith(
    _$InstructorImpl value,
    $Res Function(_$InstructorImpl) then,
  ) = __$$InstructorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String name,
    String role,
    String? image,
    String? bio,
    List<String> credentials,
  });
}

/// @nodoc
class __$$InstructorImplCopyWithImpl<$Res>
    extends _$InstructorCopyWithImpl<$Res, _$InstructorImpl>
    implements _$$InstructorImplCopyWith<$Res> {
  __$$InstructorImplCopyWithImpl(
    _$InstructorImpl _value,
    $Res Function(_$InstructorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Instructor
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? role = null,
    Object? image = freezed,
    Object? bio = freezed,
    Object? credentials = null,
  }) {
    return _then(
      _$InstructorImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        bio: freezed == bio
            ? _value.bio
            : bio // ignore: cast_nullable_to_non_nullable
                  as String?,
        credentials: null == credentials
            ? _value._credentials
            : credentials // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$InstructorImpl implements _Instructor {
  const _$InstructorImpl({
    required this.id,
    required this.name,
    required this.role,
    this.image,
    this.bio,
    required final List<String> credentials,
  }) : _credentials = credentials;

  factory _$InstructorImpl.fromJson(Map<String, dynamic> json) =>
      _$$InstructorImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String role;
  @override
  final String? image;
  @override
  final String? bio;
  final List<String> _credentials;
  @override
  List<String> get credentials {
    if (_credentials is EqualUnmodifiableListView) return _credentials;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_credentials);
  }

  @override
  String toString() {
    return 'Instructor(id: $id, name: $name, role: $role, image: $image, bio: $bio, credentials: $credentials)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InstructorImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            const DeepCollectionEquality().equals(
              other._credentials,
              _credentials,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    role,
    image,
    bio,
    const DeepCollectionEquality().hash(_credentials),
  );

  /// Create a copy of Instructor
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InstructorImplCopyWith<_$InstructorImpl> get copyWith =>
      __$$InstructorImplCopyWithImpl<_$InstructorImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InstructorImplToJson(this);
  }
}

abstract class _Instructor implements Instructor {
  const factory _Instructor({
    required final int id,
    required final String name,
    required final String role,
    final String? image,
    final String? bio,
    required final List<String> credentials,
  }) = _$InstructorImpl;

  factory _Instructor.fromJson(Map<String, dynamic> json) =
      _$InstructorImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get role;
  @override
  String? get image;
  @override
  String? get bio;
  @override
  List<String> get credentials;

  /// Create a copy of Instructor
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InstructorImplCopyWith<_$InstructorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
