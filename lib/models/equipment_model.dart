class EquipmentModel {
  final String id;
  final String name;
  final String serialNumber;
  final String status; // Например: "В работе", "В ремонте"

  EquipmentModel({
    required this.id,
    required this.name,
    required this.serialNumber,
    required this.status,
  });

  // Магия превращения JSON в объект
  factory EquipmentModel.fromJson(Map<String, dynamic> json) {
    return EquipmentModel(
      id: json['id'].toString(),
      name: json['name'] ?? 'Неизвестное устройство',
      serialNumber: json['serialNumber'] ?? 'Нет S/N',
      status: json['status'] ?? 'Неизвестно',
    );
  }
}
