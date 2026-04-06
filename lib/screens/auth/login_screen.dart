// import 'package:flutter/material.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Card(
//           elevation: 1,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadiusGeometry.circular(10),
//           ),
//           child: Column(
//             children: [
//               SizedBox(width: 50, height: 50),
//               Text(
//                 "ВХОД",
//                 style: TextStyle(
//                   fontSize: 30,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black,
//                 ),
//               ),

//               SizedBox(width: 20, height: 20),
//               Padding(
//                 padding: EdgeInsets.only(top: 20),
//                 child: TextField(
//                   decoration: InputDecoration(
//                     labelText: "Введите имя пользователя:",
//                   ),
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black,
//                   ),
//                 ),
//               ),
//               SizedBox(width: 20, height: 20),
//               Padding(
//                 padding: EdgeInsets.only(top: 20),
//                 child: TextField(
//                   decoration: InputDecoration(
//                     labelText: "Введите пароль ",
//                   ),
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black,
//                   ),
//                 ),
//               ),
//               SizedBox(width: 20, height: 20),
//               GestureDetector(
//                 onTap: () {},
//                 child: Text(
//                   "Забыли пароль?",
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black,
//                   ),
//                 ),
//               ),
//               SizedBox(width: 20, height: 20),
//               GestureDetector(
//                 onTap: () {},
//                 child: Text(
//                   "Зарегистрироваться",
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black,
//                   ),
//                 ),
//               ),
//               SizedBox(width: 20, height: 20),
//               GestureDetector(
//                 onTap: () {},
//                 child: Text(
//                   "ВОЙТИ",
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../config/themes/app_colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Контроллеры для получения данных (понадобятся для AuthUseCase)
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Общий стиль текста из твоего примера
  final TextStyle _labelStyle = const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background, // Используем цвет из конфига
      body: Center(
        child: SingleChildScrollView(
          // Чтобы не было ошибок переполнения при вводе
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0), // Отступы внутри карточки
                child: Column(
                  mainAxisSize:
                      MainAxisSize.min, // Карточка по размеру контента
                  children: [
                    const Text(
                      "ВХОД",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 30),

                    TextField(
                      controller: _usernameController,
                      style: _labelStyle,
                      decoration: const InputDecoration(
                        labelText: "Введите имя пользователя:",
                        labelStyle: TextStyle(
                          fontWeight: FontWeight.normal,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      style: _labelStyle,
                      decoration: const InputDecoration(
                        labelText: "Введите пароль:",
                        labelStyle: TextStyle(
                          fontWeight: FontWeight.normal,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    GestureDetector(
                      onTap: () {
                        // Логика восстановления пароля
                      },
                      child: Text("Забыли пароль?", style: _labelStyle),
                    ),
                    const SizedBox(height: 20),

                    GestureDetector(
                      onTap: () {
                        // Navigator.pushNamed(context, '/register');
                      },
                      child: Text("Зарегистрироваться", style: _labelStyle),
                    ),
                    const SizedBox(height: 30),

                    // Кнопка Входа
                    GestureDetector(
                      onTap: () {
                        // Здесь будет: ref.read(authProvider.notifier).login(...)
                        Navigator.pushReplacementNamed(context, '/home');
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 15,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          "ВОЙТИ",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors
                                .white, // Белый текст на синем фоне лучше читается
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
