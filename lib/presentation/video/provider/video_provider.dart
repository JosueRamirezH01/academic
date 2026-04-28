import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/entities/course/course.dart';

import '../../../domain/entities/course/lesson.dart';


final videoPlayerProvider = StateNotifierProvider.family<VideoPlayerNotifier, VideoPlayerState, Course>((ref, course) {
  return VideoPlayerNotifier(course);
});

class VideoPlayerState {
  final Course course;
  final List<Lesson> lessons;
  final int currentIndex;
  final Set<int> completedLessonIds;

  const VideoPlayerState({
    required this.course,
    required this.lessons,
    required this.currentIndex,
    this.completedLessonIds = const {},
  });

  Lesson get currentLesson => lessons[currentIndex];
  bool get hasNext => currentIndex < lessons.length - 1;
  bool get hasPrevious => currentIndex > 0;
  bool get currentIsCompleted =>
      completedLessonIds.contains(currentLesson.id);
  double get progressFraction =>
      lessons.isEmpty ? 0 : completedLessonIds.length / lessons.length;

  VideoPlayerState copyWith({
    Course? course,
    List<Lesson>? lessons,
    int? currentIndex,
    Set<int>? completedLessonIds,
  }) {
    return VideoPlayerState(
      course: course ?? this.course,
      lessons: lessons ?? this.lessons,
      currentIndex: currentIndex ?? this.currentIndex,
      completedLessonIds: completedLessonIds ?? this.completedLessonIds,
    );
  }
}

class VideoPlayerNotifier extends StateNotifier<VideoPlayerState> {
  VideoPlayerNotifier(Course course)
      : super(VideoPlayerState(
    course: course,
    lessons: _extractLessons(course),
    currentIndex: 0,
  ));

  static List<Lesson> _extractLessons(Course course) => course.modules
      .expand((m) => m.lessons)
      .where((l) => l.type == 'video')
      .toList();

  void next() {
    if (state.hasNext) state = state.copyWith(currentIndex: state.currentIndex + 1);
  }

  void previous() {
    if (state.hasPrevious) state = state.copyWith(currentIndex: state.currentIndex - 1);
  }

  void goTo(int index) {
    if (index >= 0 && index < state.lessons.length) {
      state = state.copyWith(currentIndex: index);
    }
  }

  void markCurrentCompleted() {
    final updated = {...state.completedLessonIds, state.currentLesson.id};
    state = state.copyWith(completedLessonIds: updated);
    if (state.hasNext) Future.delayed(const Duration(milliseconds: 400), next);
  }

  void toggleCompleted(int lessonId) {
    final updated = {...state.completedLessonIds};
    updated.contains(lessonId) ? updated.remove(lessonId) : updated.add(lessonId);
    state = state.copyWith(completedLessonIds: updated);
  }
}