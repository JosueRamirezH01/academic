import 'package:academic/domain/entities/course/quiz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'lesson.dart';


part 'module.freezed.dart';
part 'module.g.dart';
@freezed
class Module with _$Module {
  const factory Module({
    required int id,
    required String title,
    String? description,
    required int order,
    required List<Lesson> lessons,
    Quiz? quiz,
    int? quizId,
  }) = _Module;

  factory Module.fromJson(Map<String, dynamic> json) =>
      _$ModuleFromJson(json);
}