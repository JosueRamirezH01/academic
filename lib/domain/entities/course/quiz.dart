import 'package:academic/domain/entities/course/question.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'quiz.freezed.dart';
part 'quiz.g.dart';
@freezed
class Quiz with _$Quiz {
  const factory Quiz({
    required int id,
    required String title,
    String? description,
    required String quiz_type,
    required int passing_score,
    required int time_limit_minutes,
    required int max_attempts,
    required List<Question> questions,
  }) = _Quiz;

  factory Quiz.fromJson(Map<String, dynamic> json) =>
      _$QuizFromJson(json);
}