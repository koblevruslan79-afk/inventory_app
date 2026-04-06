import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/providers/auth/auth_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Читаем роль из провайдера. Теперь экран "слушает" Riverpod!
    final role = ref.watch(authRoleProvider);
    final bool isAdmin = role == UserRole.admin;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      // --- 1. ШАПКА ---
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Привет, Иван! 👋",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            Text(
              isAdmin ? "Администратор" : "Сотрудник",
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          _buildNotificationIcon(context, count: 3),
          const SizedBox(width: 8),
          const CircleAvatar(
            radius: 18,
            backgroundColor: Colors.blueAccent,
            child: Icon(Icons.person, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 16),
        ],
      ),

      // --- 2. ГЛАВНАЯ КНОПКА (СКАНИРОВАНИЕ) ---
      floatingActionButton: FloatingActionButton(
        onPressed: () => print("Сканируем..."),
        backgroundColor: Colors.blueAccent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.qr_code_scanner, size: 32, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // --- 3. НИЖНЯЯ ПАНЕЛЬ НАВИГАЦИИ ---
      bottomNavigationBar: _buildBottomAppBar(isAdmin),

      // --- 4. ТЕЛО ЭКРАНА ---
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            const SizedBox(height: 24),

            // Дашборд статистики (только для Админа)
            if (isAdmin) ...[
              const Text(
                "Требует внимания",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _buildStatCard(
                    "В ремонте",
                    "12",
                    Colors.redAccent,
                    Icons.build_circle,
                  ),
                  const SizedBox(width: 12),
                  _buildStatCard(
                    "Без гарантии",
                    "5",
                    Colors.orangeAccent,
                    Icons.warning_rounded,
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],

            const Text(
              "Быстрые действия",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildActionsRow(isAdmin),
            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isAdmin ? "Последние операции" : "Моё оборудование",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  "См. все",
                  style: TextStyle(
                    color: Colors.blueAccent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildActivityList(isAdmin),

            const SizedBox(height: 40), // Отступ под FAB
          ],
        ),
      ),
    );
  }

  // --- ВСЕ ФУНКЦИИ И ВИДЖЕТЫ ЭКРАНА ---

  Widget _buildNotificationIcon(BuildContext context, {required int count}) {
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.notifications_none, color: Colors.black87),
          onPressed: () => print("Уведомления"),
        ),
        if (count > 0)
          Positioned(
            right: 8,
            top: 8,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.redAccent,
                shape: BoxShape.circle,
              ),
              child: Text(
                '$count',
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Поиск по S/N, модели или человеку...",
          hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          suffixIcon: const Icon(Icons.qr_code, color: Colors.blueAccent),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String count,
    Color color,
    IconData icon,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  count,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: color.withOpacity(0.8),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionsRow(bool isAdmin) {
    if (isAdmin) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildActionIcon("Добавить", Icons.add_box, Colors.teal),
          _buildActionIcon("Списание", Icons.delete_sweep, Colors.purple),
          _buildActionIcon("Сотрудники", Icons.people, Colors.indigo),
          _buildActionIcon("Отчеты", Icons.assessment, Colors.orange),
        ],
      );
    } else {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildActionIcon("Моя техника", Icons.laptop_mac, Colors.blue),
          _buildActionIcon("Сломалось", Icons.report_problem, Colors.red),
          _buildActionIcon("Передать", Icons.sync_alt, Colors.green),
          _buildActionIcon("Справка", Icons.help_outline, Colors.grey),
        ],
      );
    }
  }

  Widget _buildActionIcon(String label, IconData icon, Color color) {
    return InkWell(
      onTap: () => print("Клик на $label"),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityList(bool isAdmin) {
    if (isAdmin) {
      return Column(
        children: [
          _activityTile(
            "Монитор Dell U2720Q",
            "Отсканирован • Кабинет 302",
            "5 мин назад",
            Icons.desktop_windows,
            Colors.green,
          ),
          _activityTile(
            "Принтер HP LaserJet",
            "Заявка на ремонт • Склад",
            "1 час назад",
            Icons.print,
            Colors.orange,
          ),
          _activityTile(
            "MacBook Pro 16",
            "Выдан: Смирнов А.",
            "Вчера",
            Icons.laptop_mac,
            Colors.blue,
          ),
        ],
      );
    } else {
      return Column(
        children: [
          _activityTile(
            "MacBook Pro 16",
            "У вас в пользовании",
            "В работе",
            Icons.laptop_mac,
            Colors.blue,
          ),
          _activityTile(
            "Мышь MX Master 3",
            "У вас в пользовании",
            "В работе",
            Icons.mouse,
            Colors.grey,
          ),
        ],
      );
    }
  }

  Widget _activityTile(
    String title,
    String subtitle,
    String time,
    IconData icon,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        trailing: Text(
          time,
          style: const TextStyle(fontSize: 11, color: Colors.grey),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),
    );
  }

  Widget _buildBottomAppBar(bool isAdmin) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      color: Colors.white,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                _bottomNavButton("Главная", Icons.home, true),
                _bottomNavButton("Каталог", Icons.inventory_2_outlined, false),
              ],
            ),
            Row(
              children: [
                _bottomNavButton(
                  isAdmin ? "Отчеты" : "Заявки",
                  Icons.bar_chart_outlined,
                  false,
                ),
                _bottomNavButton("Профиль", Icons.person_outline, false),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bottomNavButton(String label, IconData icon, bool isActive) {
    final color = isActive ? Colors.blueAccent : Colors.grey;
    return MaterialButton(
      minWidth: 40,
      onPressed: () => print("Переход на $label"),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color),
          Text(label, style: TextStyle(color: color, fontSize: 10)),
        ],
      ),
    );
  }
}
