import 'package:flutter/material.dart';
import '../../navigation/app_router.dart';

class EquipmentListScreen extends StatelessWidget {
  const EquipmentListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Оборудование")),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.laptop),
            title: Text("Ноутбук Apple MacBook $index"),
            subtitle: const Text("S/N: ABC123456789"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () =>
                Navigator.pushNamed(context, AppRouter.equipmentDetail),
          );
        },
      ),
    );
  }
}
