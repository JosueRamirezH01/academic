// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'final_exam.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FinalExamImpl _$$FinalExamImplFromJson(Map<String, dynamic> json) =>
    _$FinalExamImpl(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String?,
      quiz_type: json['quiz_type'] as String,
      passing_score: (json['passing_score'] as num).toInt(),
      time_limit_minutes: (json['time_limit_minutes'] as num).toInt(),
      max_attempts: (json['max_attempts'] as num).toInt(),
      questions: (json['questions'] as List<dynamic>)
          .map((e) => Question.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$FinalExamImplToJson(_$FinalExamImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'quiz_type': instance.quiz_type,
      'passing_score': instance.passing_score,
      'time_limit_minutes': instance.time_limit_minutes,
      'max_attempts': instance.max_attempts,
      'questions': instance.questions,
    };
