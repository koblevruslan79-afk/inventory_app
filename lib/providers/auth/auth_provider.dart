import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../data/repositories/auth_repository.dart';

// 1. Создаем клиент для запросов (Dio)
final dioProvider = Provider(
  (ref) => Dio(BaseOptions(baseUrl: 'http://127.0.0.1:8000/api/')),
);

// 2. Создаем сам репозиторий (тот самый, который нужен кнопке)
final authRepositoryProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  dio.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));
  return AuthRepository(dio);
});

// 3. Состояние токена (строка)
final authTokenProvider = StateProvider<String?>((ref) => null);

// 4. Роли пользователей
enum UserRole { admin, user }

// 5. Состояние роли
final authRoleProvider = StateProvider<UserRole>((ref) => UserRole.user);
