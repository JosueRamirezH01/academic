
import 'package:academic/domain/entities/course/course.dart';
import 'package:dio/dio.dart';

import '../../core/service/dio_service.dart';
import '../../core/utils/AppLogger.dart';
import '../../domain/repositories/category_repository.dart';

class CourseRepositoryImpl implements CoursesRepository {

  CourseRepositoryImpl({Dio? dio}) : _dio = dio ?? DioService.instance.dio;
  final Dio _dio;

  @override
  Future<List<Course>> getCourses() async {
    try{
      final response = await _dio.get('/academy/courses/');
      final List<dynamic> listJson = response.data;
      final course = listJson.map((json) => Course.fromJson(json)).toList();
      return course;
    }catch(e,stack){
      AppLogger.error(
        'Error en getCourses',
        error: e,
        stackTrace: stack,
      );
      throw _handleError(e);
    }
  }
  Exception _handleError(dynamic error) {
    AppLogger.error('Error en CategoryRepositoryImpl', error: error);

    if (error is DioException) {
      final response = error.response;
      if (response != null && response.data != null) {
        final message = response.data['message'] as String?;
        return Exception(message ?? 'Error al obtener las categorias');
      }
      return Exception('Error de conexión: ${error.message}');
    }

    if (error is Exception) {
      return error;
    }

    return Exception('Error inesperado: $error');
  }
}