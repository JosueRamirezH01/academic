// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  String? get username => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get first_name => throw _privateConstructorUsedError;
  String? get last_name => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get address_detail => throw _privateConstructorUsedError;
  String? get district => throw _privateConstructorUsedError;
  String? get province => throw _privateConstructorUsedError;
  String? get department => throw _privateConstructorUsedError;
  String? get birth_date => throw _privateConstructorUsedError;
  bool? get stk_user => throw _privateConstructorUsedError;
  String? get membership_date_exp => throw _privateConstructorUsedError;
  String? get referral_code => throw _privateConstructorUsedError;
  bool? get is_demo => throw _privateConstructorUsedError;
  String? get date_joined => throw _privateConstructorUsedError;
  String? get revenue => throw _privateConstructorUsedError;

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call({
    String? username,
    String? email,
    String? first_name,
    String? last_name,
    String? phone,
    String? address_detail,
    String? district,
    String? province,
    String? department,
    String? birth_date,
    bool? stk_user,
    String? membership_date_exp,
    String? referral_code,
    bool? is_demo,
    String? date_joined,
    String? revenue,
  });
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = freezed,
    Object? email = freezed,
    Object? first_name = freezed,
    Object? last_name = freezed,
    Object? phone = freezed,
    Object? address_detail = freezed,
    Object? district = freezed,
    Object? province = freezed,
    Object? department = freezed,
    Object? birth_date = freezed,
    Object? stk_user = freezed,
    Object? membership_date_exp = freezed,
    Object? referral_code = freezed,
    Object? is_demo = freezed,
    Object? date_joined = freezed,
    Object? revenue = freezed,
  }) {
    return _then(
      _value.copyWith(
            username: freezed == username
                ? _value.username
                : username // ignore: cast_nullable_to_non_nullable
                      as String?,
            email: freezed == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String?,
            first_name: freezed == first_name
                ? _value.first_name
                : first_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            last_name: freezed == last_name
                ? _value.last_name
                : last_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            phone: freezed == phone
                ? _value.phone
                : phone // ignore: cast_nullable_to_non_nullable
                      as String?,
            address_detail: freezed == address_detail
                ? _value.address_detail
                : address_detail // ignore: cast_nullable_to_non_nullable
                      as String?,
            district: freezed == district
                ? _value.district
                : district // ignore: cast_nullable_to_non_nullable
                      as String?,
            province: freezed == province
                ? _value.province
                : province // ignore: cast_nullable_to_non_nullable
                      as String?,
            department: freezed == department
                ? _value.department
                : department // ignore: cast_nullable_to_non_nullable
                      as String?,
            birth_date: freezed == birth_date
                ? _value.birth_date
                : birth_date // ignore: cast_nullable_to_non_nullable
                      as String?,
            stk_user: freezed == stk_user
                ? _value.stk_user
                : stk_user // ignore: cast_nullable_to_non_nullable
                      as bool?,
            membership_date_exp: freezed == membership_date_exp
                ? _value.membership_date_exp
                : membership_date_exp // ignore: cast_nullable_to_non_nullable
                      as String?,
            referral_code: freezed == referral_code
                ? _value.referral_code
                : referral_code // ignore: cast_nullable_to_non_nullable
                      as String?,
            is_demo: freezed == is_demo
                ? _value.is_demo
                : is_demo // ignore: cast_nullable_to_non_nullable
                      as bool?,
            date_joined: freezed == date_joined
                ? _value.date_joined
                : date_joined // ignore: cast_nullable_to_non_nullable
                      as String?,
            revenue: freezed == revenue
                ? _value.revenue
                : revenue // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
    _$UserImpl value,
    $Res Function(_$UserImpl) then,
  ) = __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? username,
    String? email,
    String? first_name,
    String? last_name,
    String? phone,
    String? address_detail,
    String? district,
    String? province,
    String? department,
    String? birth_date,
    bool? stk_user,
    String? membership_date_exp,
    String? referral_code,
    bool? is_demo,
    String? date_joined,
    String? revenue,
  });
}

/// @nodoc
class __$$UserImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserImpl>
    implements _$$UserImplCopyWith<$Res> {
  __$$UserImplCopyWithImpl(_$UserImpl _value, $Res Function(_$UserImpl) _then)
    : super(_value, _then);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = freezed,
    Object? email = freezed,
    Object? first_name = freezed,
    Object? last_name = freezed,
    Object? phone = freezed,
    Object? address_detail = freezed,
    Object? district = freezed,
    Object? province = freezed,
    Object? department = freezed,
    Object? birth_date = freezed,
    Object? stk_user = freezed,
    Object? membership_date_exp = freezed,
    Object? referral_code = freezed,
    Object? is_demo = freezed,
    Object? date_joined = freezed,
    Object? revenue = freezed,
  }) {
    return _then(
      _$UserImpl(
        username: freezed == username
            ? _value.username
            : username // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        first_name: freezed == first_name
            ? _value.first_name
            : first_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        last_name: freezed == last_name
            ? _value.last_name
            : last_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _value.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        address_detail: freezed == address_detail
            ? _value.address_detail
            : address_detail // ignore: cast_nullable_to_non_nullable
                  as String?,
        district: freezed == district
            ? _value.district
            : district // ignore: cast_nullable_to_non_nullable
                  as String?,
        province: freezed == province
            ? _value.province
            : province // ignore: cast_nullable_to_non_nullable
                  as String?,
        department: freezed == department
            ? _value.department
            : department // ignore: cast_nullable_to_non_nullable
                  as String?,
        birth_date: freezed == birth_date
            ? _value.birth_date
            : birth_date // ignore: cast_nullable_to_non_nullable
                  as String?,
        stk_user: freezed == stk_user
            ? _value.stk_user
            : stk_user // ignore: cast_nullable_to_non_nullable
                  as bool?,
        membership_date_exp: freezed == membership_date_exp
            ? _value.membership_date_exp
            : membership_date_exp // ignore: cast_nullable_to_non_nullable
                  as String?,
        referral_code: freezed == referral_code
            ? _value.referral_code
            : referral_code // ignore: cast_nullable_to_non_nullable
                  as String?,
        is_demo: freezed == is_demo
            ? _value.is_demo
            : is_demo // ignore: cast_nullable_to_non_nullable
                  as bool?,
        date_joined: freezed == date_joined
            ? _value.date_joined
            : date_joined // ignore: cast_nullable_to_non_nullable
                  as String?,
        revenue: freezed == revenue
            ? _value.revenue
            : revenue // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserImpl implements _User {
  const _$UserImpl({
    this.username,
    this.email,
    this.first_name,
    this.last_name,
    this.phone,
    this.address_detail,
    this.district,
    this.province,
    this.department,
    this.birth_date,
    this.stk_user,
    this.membership_date_exp,
    this.referral_code,
    this.is_demo,
    this.date_joined,
    this.revenue,
  });

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  final String? username;
  @override
  final String? email;
  @override
  final String? first_name;
  @override
  final String? last_name;
  @override
  final String? phone;
  @override
  final String? address_detail;
  @override
  final String? district;
  @override
  final String? province;
  @override
  final String? department;
  @override
  final String? birth_date;
  @override
  final bool? stk_user;
  @override
  final String? membership_date_exp;
  @override
  final String? referral_code;
  @override
  final bool? is_demo;
  @override
  final String? date_joined;
  @override
  final String? revenue;

  @override
  String toString() {
    return 'User(username: $username, email: $email, first_name: $first_name, last_name: $last_name, phone: $phone, address_detail: $address_detail, district: $district, province: $province, department: $department, birth_date: $birth_date, stk_user: $stk_user, membership_date_exp: $membership_date_exp, referral_code: $referral_code, is_demo: $is_demo, date_joined: $date_joined, revenue: $revenue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.first_name, first_name) ||
                other.first_name == first_name) &&
            (identical(other.last_name, last_name) ||
                other.last_name == last_name) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.address_detail, address_detail) ||
                other.address_detail == address_detail) &&
            (identical(other.district, district) ||
                other.district == district) &&
            (identical(other.province, province) ||
                other.province == province) &&
            (identical(other.department, department) ||
                other.department == department) &&
            (identical(other.birth_date, birth_date) ||
                other.birth_date == birth_date) &&
            (identical(other.stk_user, stk_user) ||
                other.stk_user == stk_user) &&
            (identical(other.membership_date_exp, membership_date_exp) ||
                other.membership_date_exp == membership_date_exp) &&
            (identical(other.referral_code, referral_code) ||
                other.referral_code == referral_code) &&
            (identical(other.is_demo, is_demo) || other.is_demo == is_demo) &&
            (identical(other.date_joined, date_joined) ||
                other.date_joined == date_joined) &&
            (identical(other.revenue, revenue) || other.revenue == revenue));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    username,
    email,
    first_name,
    last_name,
    phone,
    address_detail,
    district,
    province,
    department,
    birth_date,
    stk_user,
    membership_date_exp,
    referral_code,
    is_demo,
    date_joined,
    revenue,
  );

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      __$$UserImplCopyWithImpl<_$UserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserImplToJson(this);
  }
}

abstract class _User implements User {
  const factory _User({
    final String? username,
    final String? email,
    final String? first_name,
    final String? last_name,
    final String? phone,
    final String? address_detail,
    final String? district,
    final String? province,
    final String? department,
    final String? birth_date,
    final bool? stk_user,
    final String? membership_date_exp,
    final String? referral_code,
    final bool? is_demo,
    final String? date_joined,
    final String? revenue,
  }) = _$UserImpl;

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  String? get username;
  @override
  String? get email;
  @override
  String? get first_name;
  @override
  String? get last_name;
  @override
  String? get phone;
  @override
  String? get address_detail;
  @override
  String? get district;
  @override
  String? get province;
  @override
  String? get department;
  @override
  String? get birth_date;
  @override
  bool? get stk_user;
  @override
  String? get membership_date_exp;
  @override
  String? get referral_code;
  @override
  bool? get is_demo;
  @override
  String? get date_joined;
  @override
  String? get revenue;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
