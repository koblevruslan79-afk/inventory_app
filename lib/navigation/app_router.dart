import 'package:flutter/material.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/equipment/equipment_list_screen.dart';
import '../screens/equipment/equipment_detail_screen.dart';
import '../screens/equipment/equipment_form_screen.dart';
import '../screens/inventory/inventory_scanner_screen.dart';
import '../screens/inventory/inventory_results_screen.dart';
import '../screens/reports/reports_screen.dart';
import '../screens/notifications/notifications_screen.dart';

class AppRouter {
  static const String login = '/';
  static const String register = '/register';
  static const String home = '/home';
  static const String equipmentList = '/equipment_list';
  static const String equipmentDetail = '/equipment_detail';
  static const String equipmentForm = '/equipment_form';
  static const String inventoryScanner = '/inventory_scanner';
  static const String inventoryResults = '/inventory_results';
  static const String reports = '/reports';
  static const String notifications = '/notifications';

  static Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginScreen(),
    register: (context) => const RegisterScreen(),
    home: (context) => const HomeScreen(),
    equipmentList: (context) => const EquipmentListScreen(),
    equipmentDetail: (context) => const EquipmentDetailScreen(),
    equipmentForm: (context) => const EquipmentFormScreen(),
    inventoryScanner: (context) => const InventoryScannerScreen(),
    inventoryResults: (context) => const InventoryResultsScreen(),
    reports: (context) => const ReportsScreen(),
    notifications: (context) => const NotificationsScreen(),
  };
}
