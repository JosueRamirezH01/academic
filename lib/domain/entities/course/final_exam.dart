import 'package:academic/domain/entities/course/question.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'final_exam.freezed.dart';
part 'final_exam.g.dart';
@freezed
class FinalExam with _$FinalExam {
  const factory FinalExam({
    required int id,
    required String title,
    String? description,
    required String quiz_type,
    required int passing_score,
    required int time_limit_minutes,
    required int max_attempts,
    required List<Question> questions,
  }) = _FinalExam;

  factory FinalExam.fromJson(Map<String, dynamic> json) =>
      _$FinalExamFromJson(json);
}
