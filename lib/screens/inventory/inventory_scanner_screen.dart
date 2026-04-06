// inventory_scanner_screen.dart
import 'package:flutter/material.dart';
import '../../navigation/app_router.dart';

class InventoryScannerScreen extends StatelessWidget {
  const InventoryScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Сканирование")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.camera_alt, size: 100, color: Colors.grey),
            const Text("Место для камеры"),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, AppRouter.inventoryResults),
              child: const Text("Имитировать успешный скан"),
            ),
          ],
        ),
      ),
    );
  }
}
