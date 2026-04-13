import 'package:dio/dio.dart';

class AuthRepository {
  final Dio _dio;

  AuthRepository(this._dio);

  // Метод для логина
  Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      // Отправляем запрос на твой Django (используй 10.0.2.2 для эмулятора)
      final response = await _dio.post(
        'auth/jwt/create/',
        data: {'username': username, 'password': password},
      );

      if (response.statusCode == 200) {
        // Допустим, Django возвращает {'token': '...', 'is_staff': true}
        return response.data;
      } else {
        throw Exception('Ошибка авторизации');
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['error'] ?? 'Ошибка сети');
    }
  }

  Future<void> register(String username, String password, String email) async {
    try {
      await _dio.post(
        'auth/users/', // ТУТ УТОЧНИ ПУТЬ ИЗ СВОИХ URLS.PY В DJANGO
        data: {'username': username, 'password': password, 'email': email},
      );
    } on DioException catch (e) {
      // Если сервер прислал ошибку (например, юзер уже есть)
      final errorMessage =
          e.response?.data['username']?[0] ?? "Ошибка регистрации";
      throw Exception(errorMessage);
    }
  }
}
