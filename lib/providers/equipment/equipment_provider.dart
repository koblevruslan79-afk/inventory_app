import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:flutter_application_1/data/repositories/equipment_repository.dart';
import 'package:flutter_application_1/models/equipment_model.dart';

// 1. Провайдер для Dio (Настройка базы)
final dioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      // Для Android эмулятора используй 10.0.2.2 вместо localhost
      baseUrl: 'http://10.0.2.2:8000/api/',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Accept': 'application/json'},
    ),
  );
});

// 2. Провайдер для Репозитория
final equipmentRepositoryProvider = Provider<EquipmentRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return EquipmentRepository(dio);
});

// 3. Провайдер для данных (будет использоваться в UI)
final equipmentListProvider = FutureProvider<List<EquipmentModel>>((ref) async {
  final repository = ref.watch(equipmentRepositoryProvider);
  return repository.fetchEquipment();
});
