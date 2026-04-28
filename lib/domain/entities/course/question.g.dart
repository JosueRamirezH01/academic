// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuestionImpl _$$QuestionImplFromJson(Map<String, dynamic> json) =>
    _$QuestionImpl(
      id: (json['id'] as num).toInt(),
      text: json['text'] as String,
      order: (json['order'] as num).toInt(),
      attachment: json['attachment'] as String?,
      attachment_type: json['attachment_type'] as String?,
      options: (json['options'] as List<dynamic>)
          .map((e) => Option.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$QuestionImplToJson(_$QuestionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'order': instance.order,
      'attachment': instance.attachment,
      'attachment_type': instance.attachment_type,
      'options': instance.options,
    };
