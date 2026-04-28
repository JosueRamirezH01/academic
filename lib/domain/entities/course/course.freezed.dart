// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Course _$CourseFromJson(Map<String, dynamic> json) {
  return _Course.fromJson(json);
}

/// @nodoc
mixin _$Course {
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get slug => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String? get long_description => throw _privateConstructorUsedError;
  String? get target_audience => throw _privateConstructorUsedError;
  String get level => throw _privateConstructorUsedError;
  Instructor get instructor => throw _privateConstructorUsedError;
  String? get preview_image => throw _privateConstructorUsedError;
  String? get video_preview_url => throw _privateConstructorUsedError;
  List<Tag> get tags => throw _privateConstructorUsedError;
  List<Module> get modules => throw _privateConstructorUsedError;
  List<dynamic> get resources => throw _privateConstructorUsedError;
  FinalExam? get final_exam => throw _privateConstructorUsedError;
  String? get access_period => throw _privateConstructorUsedError;
  String? get certificate_type => throw _privateConstructorUsedError;
  bool get includes_materials => throw _privateConstructorUsedError;
  List<String> get learning_outcomes => throw _privateConstructorUsedError;
  int get total_duration => throw _privateConstructorUsedError;
  int get total_lessons => throw _privateConstructorUsedError;

  /// Serializes this Course to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CourseCopyWith<Course> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CourseCopyWith<$Res> {
  factory $CourseCopyWith(Course value, $Res Function(Course) then) =
      _$CourseCopyWithImpl<$Res, Course>;
  @useResult
  $Res call({
    int id,
    String title,
    String slug,
    String description,
    String? long_description,
    String? target_audience,
    String level,
    Instructor instructor,
    String? preview_image,
    String? video_preview_url,
    List<Tag> tags,
    List<Module> modules,
    List<dynamic> resources,
    FinalExam? final_exam,
    String? access_period,
    String? certificate_type,
    bool includes_materials,
    List<String> learning_outcomes,
    int total_duration,
    int total_lessons,
  });

  $InstructorCopyWith<$Res> get instructor;
  $FinalExamCopyWith<$Res>? get final_exam;
}

/// @nodoc
class _$CourseCopyWithImpl<$Res, $Val extends Course>
    implements $CourseCopyWith<$Res> {
  _$CourseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? slug = null,
    Object? description = null,
    Object? long_description = freezed,
    Object? target_audience = freezed,
    Object? level = null,
    Object? instructor = null,
    Object? preview_image = freezed,
    Object? video_preview_url = freezed,
    Object? tags = null,
    Object? modules = null,
    Object? resources = null,
    Object? final_exam = freezed,
    Object? access_period = freezed,
    Object? certificate_type = freezed,
    Object? includes_materials = null,
    Object? learning_outcomes = null,
    Object? total_duration = null,
    Object? total_lessons = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            slug: null == slug
                ? _value.slug
                : slug // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            long_description: freezed == long_description
                ? _value.long_description
                : long_description // ignore: cast_nullable_to_non_nullable
                      as String?,
            target_audience: freezed == target_audience
                ? _value.target_audience
                : target_audience // ignore: cast_nullable_to_non_nullable
                      as String?,
            level: null == level
                ? _value.level
                : level // ignore: cast_nullable_to_non_nullable
                      as String,
            instructor: null == instructor
                ? _value.instructor
                : instructor // ignore: cast_nullable_to_non_nullable
                      as Instructor,
            preview_image: freezed == preview_image
                ? _value.preview_image
                : preview_image // ignore: cast_nullable_to_non_nullable
                      as String?,
            video_preview_url: freezed == video_preview_url
                ? _value.video_preview_url
                : video_preview_url // ignore: cast_nullable_to_non_nullable
                      as String?,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<Tag>,
            modules: null == modules
                ? _value.modules
                : modules // ignore: cast_nullable_to_non_nullable
                      as List<Module>,
            resources: null == resources
                ? _value.resources
                : resources // ignore: cast_nullable_to_non_nullable
                      as List<dynamic>,
            final_exam: freezed == final_exam
                ? _value.final_exam
                : final_exam // ignore: cast_nullable_to_non_nullable
                      as FinalExam?,
            access_period: freezed == access_period
                ? _value.access_period
                : access_period // ignore: cast_nullable_to_non_nullable
                      as String?,
            certificate_type: freezed == certificate_type
                ? _value.certificate_type
                : certificate_type // ignore: cast_nullable_to_non_nullable
                      as String?,
            includes_materials: null == includes_materials
                ? _value.includes_materials
                : includes_materials // ignore: cast_nullable_to_non_nullable
                      as bool,
            learning_outcomes: null == learning_outcomes
                ? _value.learning_outcomes
                : learning_outcomes // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            total_duration: null == total_duration
                ? _value.total_duration
                : total_duration // ignore: cast_nullable_to_non_nullable
                      as int,
            total_lessons: null == total_lessons
                ? _value.total_lessons
                : total_lessons // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InstructorCopyWith<$Res> get instructor {
    return $InstructorCopyWith<$Res>(_value.instructor, (value) {
      return _then(_value.copyWith(instructor: value) as $Val);
    });
  }

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FinalExamCopyWith<$Res>? get final_exam {
    if (_value.final_exam == null) {
      return null;
    }

    return $FinalExamCopyWith<$Res>(_value.final_exam!, (value) {
      return _then(_value.copyWith(final_exam: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CourseImplCopyWith<$Res> implements $CourseCopyWith<$Res> {
  factory _$$CourseImplCopyWith(
    _$CourseImpl value,
    $Res Function(_$CourseImpl) then,
  ) = __$$CourseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String title,
    String slug,
    String description,
    String? long_description,
    String? target_audience,
    String level,
    Instructor instructor,
    String? preview_image,
    String? video_preview_url,
    List<Tag> tags,
    List<Module> modules,
    List<dynamic> resources,
    FinalExam? final_exam,
    String? access_period,
    String? certificate_type,
    bool includes_materials,
    List<String> learning_outcomes,
    int total_duration,
    int total_lessons,
  });

  @override
  $InstructorCopyWith<$Res> get instructor;
  @override
  $FinalExamCopyWith<$Res>? get final_exam;
}

/// @nodoc
class __$$CourseImplCopyWithImpl<$Res>
    extends _$CourseCopyWithImpl<$Res, _$CourseImpl>
    implements _$$CourseImplCopyWith<$Res> {
  __$$CourseImplCopyWithImpl(
    _$CourseImpl _value,
    $Res Function(_$CourseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? slug = null,
    Object? description = null,
    Object? long_description = freezed,
    Object? target_audience = freezed,
    Object? level = null,
    Object? instructor = null,
    Object? preview_image = freezed,
    Object? video_preview_url = freezed,
    Object? tags = null,
    Object? modules = null,
    Object? resources = null,
    Object? final_exam = freezed,
    Object? access_period = freezed,
    Object? certificate_type = freezed,
    Object? includes_materials = null,
    Object? learning_outcomes = null,
    Object? total_duration = null,
    Object? total_lessons = null,
  }) {
    return _then(
      _$CourseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        slug: null == slug
            ? _value.slug
            : slug // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        long_description: freezed == long_description
            ? _value.long_description
            : long_description // ignore: cast_nullable_to_non_nullable
                  as String?,
        target_audience: freezed == target_audience
            ? _value.target_audience
            : target_audience // ignore: cast_nullable_to_non_nullable
                  as String?,
        level: null == level
            ? _value.level
            : level // ignore: cast_nullable_to_non_nullable
                  as String,
        instructor: null == instructor
            ? _value.instructor
            : instructor // ignore: cast_nullable_to_non_nullable
                  as Instructor,
        preview_image: freezed == preview_image
            ? _value.preview_image
            : preview_image // ignore: cast_nullable_to_non_nullable
                  as String?,
        video_preview_url: freezed == video_preview_url
            ? _value.video_preview_url
            : video_preview_url // ignore: cast_nullable_to_non_nullable
                  as String?,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<Tag>,
        modules: null == modules
            ? _value._modules
            : modules // ignore: cast_nullable_to_non_nullable
                  as List<Module>,
        resources: null == resources
            ? _value._resources
            : resources // ignore: cast_nullable_to_non_nullable
                  as List<dynamic>,
        final_exam: freezed == final_exam
            ? _value.final_exam
            : final_exam // ignore: cast_nullable_to_non_nullable
                  as FinalExam?,
        access_period: freezed == access_period
            ? _value.access_period
            : access_period // ignore: cast_nullable_to_non_nullable
                  as String?,
        certificate_type: freezed == certificate_type
            ? _value.certificate_type
            : certificate_type // ignore: cast_nullable_to_non_nullable
                  as String?,
        includes_materials: null == includes_materials
            ? _value.includes_materials
            : includes_materials // ignore: cast_nullable_to_non_nullable
                  as bool,
        learning_outcomes: null == learning_outcomes
            ? _value._learning_outcomes
            : learning_outcomes // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        total_duration: null == total_duration
            ? _value.total_duration
            : total_duration // ignore: cast_nullable_to_non_nullable
                  as int,
        total_lessons: null == total_lessons
            ? _value.total_lessons
            : total_lessons // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CourseImpl implements _Course {
  const _$CourseImpl({
    required this.id,
    required this.title,
    required this.slug,
    required this.description,
    this.long_description,
    this.target_audience,
    required this.level,
    required this.instructor,
    this.preview_image,
    this.video_preview_url,
    required final List<Tag> tags,
    required final List<Module> modules,
    final List<dynamic> resources = const [],
    this.final_exam,
    this.access_period,
    this.certificate_type,
    this.includes_materials = false,
    final List<String> learning_outcomes = const [],
    required this.total_duration,
    required this.total_lessons,
  }) : _tags = tags,
       _modules = modules,
       _resources = resources,
       _learning_outcomes = learning_outcomes;

  factory _$CourseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CourseImplFromJson(json);

  @override
  final int id;
  @override
  final String title;
  @override
  final String slug;
  @override
  final String description;
  @override
  final String? long_description;
  @override
  final String? target_audience;
  @override
  final String level;
  @override
  final Instructor instructor;
  @override
  final String? preview_image;
  @override
  final String? video_preview_url;
  final List<Tag> _tags;
  @override
  List<Tag> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  final List<Module> _modules;
  @override
  List<Module> get modules {
    if (_modules is EqualUnmodifiableListView) return _modules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_modules);
  }

  final List<dynamic> _resources;
  @override
  @JsonKey()
  List<dynamic> get resources {
    if (_resources is EqualUnmodifiableListView) return _resources;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_resources);
  }

  @override
  final FinalExam? final_exam;
  @override
  final String? access_period;
  @override
  final String? certificate_type;
  @override
  @JsonKey()
  final bool includes_materials;
  final List<String> _learning_outcomes;
  @override
  @JsonKey()
  List<String> get learning_outcomes {
    if (_learning_outcomes is EqualUnmodifiableListView)
      return _learning_outcomes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_learning_outcomes);
  }

  @override
  final int total_duration;
  @override
  final int total_lessons;

  @override
  String toString() {
    return 'Course(id: $id, title: $title, slug: $slug, description: $description, long_description: $long_description, target_audience: $target_audience, level: $level, instructor: $instructor, preview_image: $preview_image, video_preview_url: $video_preview_url, tags: $tags, modules: $modules, resources: $resources, final_exam: $final_exam, access_period: $access_period, certificate_type: $certificate_type, includes_materials: $includes_materials, learning_outcomes: $learning_outcomes, total_duration: $total_duration, total_lessons: $total_lessons)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CourseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.slug, slug) || other.slug == slug) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.long_description, long_description) ||
                other.long_description == long_description) &&
            (identical(other.target_audience, target_audience) ||
                other.target_audience == target_audience) &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.instructor, instructor) ||
                other.instructor == instructor) &&
            (identical(other.preview_image, preview_image) ||
                other.preview_image == preview_image) &&
            (identical(other.video_preview_url, video_preview_url) ||
                other.video_preview_url == video_preview_url) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            const DeepCollectionEquality().equals(other._modules, _modules) &&
            const DeepCollectionEquality().equals(
              other._resources,
              _resources,
            ) &&
            (identical(other.final_exam, final_exam) ||
                other.final_exam == final_exam) &&
            (identical(other.access_period, access_period) ||
                other.access_period == access_period) &&
            (identical(other.certificate_type, certificate_type) ||
                other.certificate_type == certificate_type) &&
            (identical(other.includes_materials, includes_materials) ||
                other.includes_materials == includes_materials) &&
            const DeepCollectionEquality().equals(
              other._learning_outcomes,
              _learning_outcomes,
            ) &&
            (identical(other.total_duration, total_duration) ||
                other.total_duration == total_duration) &&
            (identical(other.total_lessons, total_lessons) ||
                other.total_lessons == total_lessons));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    title,
    slug,
    description,
    long_description,
    target_audience,
    level,
    instructor,
    preview_image,
    video_preview_url,
    const DeepCollectionEquality().hash(_tags),
    const DeepCollectionEquality().hash(_modules),
    const DeepCollectionEquality().hash(_resources),
    final_exam,
    access_period,
    certificate_type,
    includes_materials,
    const DeepCollectionEquality().hash(_learning_outcomes),
    total_duration,
    total_lessons,
  ]);

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CourseImplCopyWith<_$CourseImpl> get copyWith =>
      __$$CourseImplCopyWithImpl<_$CourseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CourseImplToJson(this);
  }
}

abstract class _Course implements Course {
  const factory _Course({
    required final int id,
    required final String title,
    required final String slug,
    required final String description,
    final String? long_description,
    final String? target_audience,
    required final String level,
    required final Instructor instructor,
    final String? preview_image,
    final String? video_preview_url,
    required final List<Tag> tags,
    required final List<Module> modules,
    final List<dynamic> resources,
    final FinalExam? final_exam,
    final String? access_period,
    final String? certificate_type,
    final bool includes_materials,
    final List<String> learning_outcomes,
    required final int total_duration,
    required final int total_lessons,
  }) = _$CourseImpl;

  factory _Course.fromJson(Map<String, dynamic> json) = _$CourseImpl.fromJson;

  @override
  int get id;
  @override
  String get title;
  @override
  String get slug;
  @override
  String get description;
  @override
  String? get long_description;
  @override
  String? get target_audience;
  @override
  String get level;
  @override
  Instructor get instructor;
  @override
  String? get preview_image;
  @override
  String? get video_preview_url;
  @override
  List<Tag> get tags;
  @override
  List<Module> get modules;
  @override
  List<dynamic> get resources;
  @override
  FinalExam? get final_exam;
  @override
  String? get access_period;
  @override
  String? get certificate_type;
  @override
  bool get includes_materials;
  @override
  List<String> get learning_outcomes;
  @override
  int get total_duration;
  @override
  int get total_lessons;

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CourseImplCopyWith<_$CourseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
