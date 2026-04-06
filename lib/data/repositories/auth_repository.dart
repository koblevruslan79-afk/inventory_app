import 'package:dio/dio.dart';

class AuthRepository {
  final Dio _dio;

  AuthRepository(this._dio);

  // Метод для логина
  Future<String> login(String username, String password) async {
    try {
      // Отправляем данные на Django (эндпоинт может быть другим, проверь в urls.py)
      final response = await _dio.post(
        'auth/login/',
        data: {'username': username, 'password': password},
      );

      // Если Django возвращает токен (например, {'token': 'xyz...'})
      if (response.statusCode == 200) {
        return response.data['token']; // Или response.data['access'], если JWT
      } else {
        throw Exception('Ошибка авторизации');
      }
    } on DioException catch (e) {
      // Обработка ошибок Dio (сервер недоступен, 401 и т.д.)
      final errorMessage = e.response?.data['detail'] ?? 'Ошибка сети';
      throw Exception(errorMessage);
    }
  }
}
