import 'package:dio/dio.dart';
// ПРОВЕРЬ ЭТОТ ПУТЬ: он должен вести к файлу, где лежит class EquipmentModel
import '../../models/equipment_model.dart';

class EquipmentRepository {
  final Dio _dio;

  // Конструктор: принимаем готовый экземпляр Dio
  EquipmentRepository(this._dio);

  Future<List<EquipmentModel>> fetchEquipment() async {
    try {
      // Замени '/equipment' на реальный хвост твоего URL в Django
      final response = await _dio.get('equipment/');

      if (response.statusCode == 200) {
        final List data = response.data;
        return data.map((json) => EquipmentModel.fromJson(json)).toList();
      } else {
        throw Exception('Ошибка сервера: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Ошибка сети: ${e.message}');
    } catch (e) {
      throw Exception('Непредвиденная ошибка: $e');
    }
  }
}
