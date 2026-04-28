
import 'package:academic/core/service/dio_service.dart';
import 'package:academic/core/utils/AppLogger.dart';
import 'package:dio/dio.dart';

import '../../domain/entities/tag.dart';
import '../../domain/repositories/category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {

  CategoryRepositoryImpl({Dio? dio}) : _dio = dio ?? DioService.instance.dio;
  final Dio _dio;
  @override
  Future<List<Tag>> getCategories() async {
    try {
      final response = await _dio.get('/academy/course-categories/');
      final List<dynamic>  listJson = response.data;
      final tag = listJson.map((json) => Tag.fromJson(json)).toList();
      return tag;
    }catch(e, stack){
      AppLogger.error(
        'Error en getCategoria',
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