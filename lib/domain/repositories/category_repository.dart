
import 'package:academic/domain/entities/course/course.dart';

import '../entities/tag.dart';

abstract interface class CategoryRepository {
  Future<List<Tag>> getCategories();
}


abstract interface class CoursesRepository {
  Future<List<Course>> getCourses();
}