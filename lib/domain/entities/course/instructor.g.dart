// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instructor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InstructorImpl _$$InstructorImplFromJson(Map<String, dynamic> json) =>
    _$InstructorImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      role: json['role'] as String,
      image: json['image'] as String?,
      bio: json['bio'] as String?,
      credentials: (json['credentials'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$InstructorImplToJson(_$InstructorImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'role': instance.role,
      'image': instance.image,
      'bio': instance.bio,
      'credentials': instance.credentials,
    };
