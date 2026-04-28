import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class User with _$User {
  const factory User({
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
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}