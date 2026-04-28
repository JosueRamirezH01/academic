import 'package:freezed_annotation/freezed_annotation.dart';

import '../tag.dart';


part 'lesson.freezed.dart';
part 'lesson.g.dart';
@freezed
@freezed
class Lesson with _$Lesson {
  const factory Lesson({
    required int id,
    required String title,
    String? description,
    required int duration,
    String? link_video,
    String? preview_image,
    required int order,
    required String type,
    required List<Tag> tags,
    required String instructor,
    required String date,
    required int module,
  }) = _Lesson;

  factory Lesson.fromJson(Map<String, dynamic> json) =>
      _$LessonFromJson(json);
}