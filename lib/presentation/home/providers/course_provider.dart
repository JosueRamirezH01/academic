import 'package:academic/data/repositories/category_repository_impl.dart';
import 'package:academic/domain/repositories/category_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/course_repository_impl.dart';
import '../../../domain/entities/course/course.dart';
///---- PROVIDER PARA SELECCIONAR CATEGORIA
final selectedCategoryProvider = StateProvider<int?>((ref) => null);


final courseRepositoryProvider = Provider<CoursesRepository>((ref) {
  return CourseRepositoryImpl();
});

final courseNotifierProvider = StateNotifierProvider<CourseNotifier, CourseState>((ref) {
  return CourseNotifier(ref.watch(courseRepositoryProvider));
});

class CourseState {
  final List<Course> course;
  final bool isLoading;
  final String? error;
  final int currentCarouselPage;
  final int? selectedCategoryId;
  const CourseState({
    this.course = const [],
    this.isLoading = false,
    this.error,
    this.currentCarouselPage = 0,
    this.selectedCategoryId,
  });
  List<Course> get filteredCourses => selectedCategoryId == null ? course : course.where((c) => c.tags.any((t) => t.id == selectedCategoryId)).toList();

  CourseState copyWith({
    List<Course>? course,
    bool? isLoading,
    String? error,
    int? currentCarouselPage,
    int? selectedCategoryId,
    bool clearCategory = false,
  }) {
    return CourseState(
      course: course ?? this.course,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      currentCarouselPage: currentCarouselPage ?? this.currentCarouselPage,
      selectedCategoryId: clearCategory ? null : selectedCategoryId ?? this.selectedCategoryId,

    );
  }
}

class CourseNotifier extends StateNotifier<CourseState> {
  final CoursesRepository _repository;

  CourseNotifier(this._repository) : super(const CourseState()) {
    getCourse();
  }


  Future<void> getCourse({bool refresh = false}) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final course = await _repository.getCourses();
      state = state.copyWith(course: course, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  Future<void> refresh() => getCourse();

  void setCarouselPage(int page) {
    state = state.copyWith(currentCarouselPage: page);
  }

  void filterByCategory(int? categoryId) {
    state = categoryId == null
        ? state.copyWith(clearCategory: true, currentCarouselPage: 0)
        : state.copyWith(selectedCategoryId: categoryId, currentCarouselPage: 0);
  }
}
