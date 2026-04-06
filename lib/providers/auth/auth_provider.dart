import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
// ЗАМЕНИ 'flutter_application_1' на свое имя проекта, если оно другое
import 'package:flutter_application_1/data/repositories/auth_repository.dart';
import 'package:flutter_application_1/providers/equipment/equipment_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

// 1. Перечисление ролей (должно быть в начале или в отдельном файле)
enum UserRole { admin, user }

// 2. Провайдер репозитория
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return AuthRepository(dio);
});

// 3. Провайдер роли (используется в HomeScreen)
final authRoleProvider = StateProvider<UserRole>((ref) {
  return UserRole.admin; // Пока принудительно админ для тестов
});

// 4. Провайдер токена (ТОЛЬКО ОДИН РАЗ!)
final authTokenProvider = StateProvider<String?>((ref) => null);
