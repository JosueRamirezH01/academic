// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LessonImpl _$$LessonImplFromJson(Map<String, dynamic> json) => _$LessonImpl(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  description: json['description'] as String?,
  duration: (json['duration'] as num).toInt(),
  link_video: json['link_video'] as String?,
  preview_image: json['preview_image'] as String?,
  order: (json['order'] as num).toInt(),
  type: json['type'] as String,
  tags: (json['tags'] as List<dynamic>)
      .map((e) => Tag.fromJson(e as Map<String, dynamic>))
      .toList(),
  instructor: json['instructor'] as String,
  date: json['date'] as String,
  module: (json['module'] as num).toInt(),
);

Map<String, dynamic> _$$LessonImplToJson(_$LessonImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'duration': instance.duration,
      'link_video': instance.link_video,
      'preview_image': instance.preview_image,
      'order': instance.order,
      'type': instance.type,
      'tags': instance.tags,
      'instructor': instance.instructor,
      'date': instance.date,
      'module': instance.module,
    };
