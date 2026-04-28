import 'package:freezed_annotation/freezed_annotation.dart';

import '../tag.dart';
import 'final_exam.dart';
import 'instructor.dart';
import 'module.dart';

part 'course.freezed.dart';
part 'course.g.dart';
@freezed
class Course with _$Course {
  const factory Course({
    required int id,
    required String title,
    required String slug,
    required String description,
    String? long_description,
    String? target_audience,
    required String level,
    required Instructor instructor,
    String? preview_image,
    String? video_preview_url,
    required List<Tag> tags,
    required List<Module> modules,
    @Default([]) List<dynamic> resources,
    FinalExam? final_exam,
    String? access_period,
    String? certificate_type,
    @Default(false) bool includes_materials,
    @Default([]) List<String> learning_outcomes,
    required int total_duration,
    required int total_lessons,
  }) = _Course;

  factory Course.fromJson(Map<String, dynamic> json) =>
      _$CourseFromJson(json);
}