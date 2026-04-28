// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'final_exam.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FinalExam _$FinalExamFromJson(Map<String, dynamic> json) {
  return _FinalExam.fromJson(json);
}

/// @nodoc
mixin _$FinalExam {
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String get quiz_type => throw _privateConstructorUsedError;
  int get passing_score => throw _privateConstructorUsedError;
  int get time_limit_minutes => throw _privateConstructorUsedError;
  int get max_attempts => throw _privateConstructorUsedError;
  List<Question> get questions => throw _privateConstructorUsedError;

  /// Serializes this FinalExam to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FinalExam
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinalExamCopyWith<FinalExam> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinalExamCopyWith<$Res> {
  factory $FinalExamCopyWith(FinalExam value, $Res Function(FinalExam) then) =
      _$FinalExamCopyWithImpl<$Res, FinalExam>;
  @useResult
  $Res call({
    int id,
    String title,
    String? description,
    String quiz_type,
    int passing_score,
    int time_limit_minutes,
    int max_attempts,
    List<Question> questions,
  });
}

/// @nodoc
class _$FinalExamCopyWithImpl<$Res, $Val extends FinalExam>
    implements $FinalExamCopyWith<$Res> {
  _$FinalExamCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinalExam
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = freezed,
    Object? quiz_type = null,
    Object? passing_score = null,
    Object? time_limit_minutes = null,
    Object? max_attempts = null,
    Object? questions = null,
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
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            quiz_type: null == quiz_type
                ? _value.quiz_type
                : quiz_type // ignore: cast_nullable_to_non_nullable
                      as String,
            passing_score: null == passing_score
                ? _value.passing_score
                : passing_score // ignore: cast_nullable_to_non_nullable
                      as int,
            time_limit_minutes: null == time_limit_minutes
                ? _value.time_limit_minutes
                : time_limit_minutes // ignore: cast_nullable_to_non_nullable
                      as int,
            max_attempts: null == max_attempts
                ? _value.max_attempts
                : max_attempts // ignore: cast_nullable_to_non_nullable
                      as int,
            questions: null == questions
                ? _value.questions
                : questions // ignore: cast_nullable_to_non_nullable
                      as List<Question>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FinalExamImplCopyWith<$Res>
    implements $FinalExamCopyWith<$Res> {
  factory _$$FinalExamImplCopyWith(
    _$FinalExamImpl value,
    $Res Function(_$FinalExamImpl) then,
  ) = __$$FinalExamImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String title,
    String? description,
    String quiz_type,
    int passing_score,
    int time_limit_minutes,
    int max_attempts,
    List<Question> questions,
  });
}

/// @nodoc
class __$$FinalExamImplCopyWithImpl<$Res>
    extends _$FinalExamCopyWithImpl<$Res, _$FinalExamImpl>
    implements _$$FinalExamImplCopyWith<$Res> {
  __$$FinalExamImplCopyWithImpl(
    _$FinalExamImpl _value,
    $Res Function(_$FinalExamImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinalExam
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = freezed,
    Object? quiz_type = null,
    Object? passing_score = null,
    Object? time_limit_minutes = null,
    Object? max_attempts = null,
    Object? questions = null,
  }) {
    return _then(
      _$FinalExamImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        quiz_type: null == quiz_type
            ? _value.quiz_type
            : quiz_type // ignore: cast_nullable_to_non_nullable
                  as String,
        passing_score: null == passing_score
            ? _value.passing_score
            : passing_score // ignore: cast_nullable_to_non_nullable
                  as int,
        time_limit_minutes: null == time_limit_minutes
            ? _value.time_limit_minutes
            : time_limit_minutes // ignore: cast_nullable_to_non_nullable
                  as int,
        max_attempts: null == max_attempts
            ? _value.max_attempts
            : max_attempts // ignore: cast_nullable_to_non_nullable
                  as int,
        questions: null == questions
            ? _value._questions
            : questions // ignore: cast_nullable_to_non_nullable
                  as List<Question>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FinalExamImpl implements _FinalExam {
  const _$FinalExamImpl({
    required this.id,
    required this.title,
    this.description,
    required this.quiz_type,
    required this.passing_score,
    required this.time_limit_minutes,
    required this.max_attempts,
    required final List<Question> questions,
  }) : _questions = questions;

  factory _$FinalExamImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinalExamImplFromJson(json);

  @override
  final int id;
  @override
  final String title;
  @override
  final String? description;
  @override
  final String quiz_type;
  @override
  final int passing_score;
  @override
  final int time_limit_minutes;
  @override
  final int max_attempts;
  final List<Question> _questions;
  @override
  List<Question> get questions {
    if (_questions is EqualUnmodifiableListView) return _questions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_questions);
  }

  @override
  String toString() {
    return 'FinalExam(id: $id, title: $title, description: $description, quiz_type: $quiz_type, passing_score: $passing_score, time_limit_minutes: $time_limit_minutes, max_attempts: $max_attempts, questions: $questions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinalExamImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.quiz_type, quiz_type) ||
                other.quiz_type == quiz_type) &&
            (identical(other.passing_score, passing_score) ||
                other.passing_score == passing_score) &&
            (identical(other.time_limit_minutes, time_limit_minutes) ||
                other.time_limit_minutes == time_limit_minutes) &&
            (identical(other.max_attempts, max_attempts) ||
                other.max_attempts == max_attempts) &&
            const DeepCollectionEquality().equals(
              other._questions,
              _questions,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    description,
    quiz_type,
    passing_score,
    time_limit_minutes,
    max_attempts,
    const DeepCollectionEquality().hash(_questions),
  );

  /// Create a copy of FinalExam
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinalExamImplCopyWith<_$FinalExamImpl> get copyWith =>
      __$$FinalExamImplCopyWithImpl<_$FinalExamImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FinalExamImplToJson(this);
  }
}

abstract class _FinalExam implements FinalExam {
  const factory _FinalExam({
    required final int id,
    required final String title,
    final String? description,
    required final String quiz_type,
    required final int passing_score,
    required final int time_limit_minutes,
    required final int max_attempts,
    required final List<Question> questions,
  }) = _$FinalExamImpl;

  factory _FinalExam.fromJson(Map<String, dynamic> json) =
      _$FinalExamImpl.fromJson;

  @override
  int get id;
  @override
  String get title;
  @override
  String? get description;
  @override
  String get quiz_type;
  @override
  int get passing_score;
  @override
  int get time_limit_minutes;
  @override
  int get max_attempts;
  @override
  List<Question> get questions;

  /// Create a copy of FinalExam
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinalExamImplCopyWith<_$FinalExamImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
