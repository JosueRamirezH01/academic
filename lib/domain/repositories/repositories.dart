import '../entities/entities.dart';

abstract class ClassRepository {
  Future<List<LiveClass>> getLiveClasses();
  Future<List<CourseClass>> getNewClasses({String? categoryFilter});
  Future<List<Category>> getCategories();
}

abstract class UserRepository {
  Future<AppUser> getCurrentUser();
  Future<UserProgress> getUserProgress();
}
