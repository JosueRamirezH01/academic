// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CourseImpl _$$CourseImplFromJson(Map<String, dynamic> json) => _$CourseImpl(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  slug: json['slug'] as String,
  description: json['description'] as String,
  long_description: json['long_description'] as String?,
  target_audience: json['target_audience'] as String?,
  level: json['level'] as String,
  instructor: Instructor.fromJson(json['instructor'] as Map<String, dynamic>),
  preview_image: json['preview_image'] as String?,
  video_preview_url: json['video_preview_url'] as String?,
  tags: (json['tags'] as List<dynamic>)
      .map((e) => Tag.fromJson(e as Map<String, dynamic>))
      .toList(),
  modules: (json['modules'] as List<dynamic>)
      .map((e) => Module.fromJson(e as Map<String, dynamic>))
      .toList(),
  resources: json['resources'] as List<dynamic>? ?? const [],
  final_exam: json['final_exam'] == null
      ? null
      : FinalExam.fromJson(json['final_exam'] as Map<String, dynamic>),
  access_period: json['access_period'] as String?,
  certificate_type: json['certificate_type'] as String?,
  includes_materials: json['includes_materials'] as bool? ?? false,
  learning_outcomes:
      (json['learning_outcomes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  total_duration: (json['total_duration'] as num).toInt(),
  total_lessons: (json['total_lessons'] as num).toInt(),
);

Map<String, dynamic> _$$CourseImplToJson(_$CourseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'slug': instance.slug,
      'description': instance.description,
      'long_description': instance.long_description,
      'target_audience': instance.target_audience,
      'level': instance.level,
      'instructor': instance.instructor,
      'preview_image': instance.preview_image,
      'video_preview_url': instance.video_preview_url,
      'tags': instance.tags,
      'modules': instance.modules,
      'resources': instance.resources,
      'final_exam': instance.final_exam,
      'access_period': instance.access_period,
      'certificate_type': instance.certificate_type,
      'includes_materials': instance.includes_materials,
      'learning_outcomes': instance.learning_outcomes,
      'total_duration': instance.total_duration,
      'total_lessons': instance.total_lessons,
    };
