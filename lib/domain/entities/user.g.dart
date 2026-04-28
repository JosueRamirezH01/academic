// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
  username: json['username'] as String?,
  email: json['email'] as String?,
  first_name: json['first_name'] as String?,
  last_name: json['last_name'] as String?,
  phone: json['phone'] as String?,
  address_detail: json['address_detail'] as String?,
  district: json['district'] as String?,
  province: json['province'] as String?,
  department: json['department'] as String?,
  birth_date: json['birth_date'] as String?,
  stk_user: json['stk_user'] as bool?,
  membership_date_exp: json['membership_date_exp'] as String?,
  referral_code: json['referral_code'] as String?,
  is_demo: json['is_demo'] as bool?,
  date_joined: json['date_joined'] as String?,
  revenue: json['revenue'] as String?,
);

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'username': instance.username,
      'email': instance.email,
      'first_name': instance.first_name,
      'last_name': instance.last_name,
      'phone': instance.phone,
      'address_detail': instance.address_detail,
      'district': instance.district,
      'province': instance.province,
      'department': instance.department,
      'birth_date': instance.birth_date,
      'stk_user': instance.stk_user,
      'membership_date_exp': instance.membership_date_exp,
      'referral_code': instance.referral_code,
      'is_demo': instance.is_demo,
      'date_joined': instance.date_joined,
      'revenue': instance.revenue,
    };
