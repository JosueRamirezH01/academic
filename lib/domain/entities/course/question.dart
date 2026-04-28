import 'package:freezed_annotation/freezed_annotation.dart';

import 'option.dart';


part 'question.freezed.dart';
part 'question.g.dart';
@freezed
class Question with _$Question {
  const factory Question({
    required int id,
    required String text,
    required int order,
    String? attachment,
    String? attachment_type,
    required List<Option> options,
  }) = _Question;

  factory Question.fromJson(Map<String, dynamic> json) =>
      _$QuestionFromJson(json);
}