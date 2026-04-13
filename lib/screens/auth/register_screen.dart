import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/providers/auth/auth_provider.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Фокус-ноды для переключения между полями с клавиатуры
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  // Красивое отображение ошибок (как на экране входа)
  void _showMessage(String message, {bool isError = true}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError
                  ? Icons.error_outline_rounded
                  : Icons.check_circle_outline_rounded,
              color: Colors.white,
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: isError
            ? Colors.redAccent.shade400
            : Colors.green.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  // Регулярное выражение для проверки валидности email (наличие @ и домена)
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    );
    return emailRegex.hasMatch(email);
  }

  Future<void> _handleRegister() async {
    FocusScope.of(context).unfocus(); // Прячем клавиатуру
    if (_passwordController.text != _confirmPasswordController.text) {
      _showMessage("Пароли не совпадают!");
      return;
    }
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final authRepo = ref.read(authRepositoryProvider);

      await authRepo.register(
        _usernameController.text.trim(),
        _passwordController.text.trim(),
        _emailController.text.trim(),
      );

      _showMessage("Успешно! Теперь войдите с новыми данными.", isError: false);

      if (mounted) {
        Navigator.pop(context); // Возвращаемся на экран входа
      }
    } catch (e) {
      final errorMsg = e.toString().replaceAll('Exception: ', '');
      _showMessage(errorMsg.isEmpty ? 'Ошибка при регистрации' : errorMsg);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.blueGrey.shade900,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      // ExtendBodyBehindAppBar делает так, чтобы скролл заходил под AppBar
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 16.0,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // --- ШАПКА ---
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.person_add_rounded,
                      size: 72,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    "Создать аккаунт",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: Colors.blueGrey.shade900,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Заполните данные для регистрации",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.blueGrey.shade400,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 48),

                  // --- ПОЛЕ: ЛОГИН ---
                  TextFormField(
                    controller: _usernameController,
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) =>
                        FocusScope.of(context).requestFocus(_emailFocusNode),
                    decoration: InputDecoration(
                      labelText: "Имя пользователя",
                      hintText: "Придумайте логин",
                      prefixIcon: Icon(
                        Icons.person_outline_rounded,
                        color: primaryColor,
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: primaryColor, width: 2),
                      ),
                    ),
                    validator: (v) {
                      if (v!.trim().isEmpty) return "Это поле обязательно";
                      if (v.trim().length < 3)
                        return "Логин должен быть не короче 3 символов";
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  // --- ПОЛЕ: EMAIL ---
                  TextFormField(
                    controller: _emailController,
                    focusNode: _emailFocusNode,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) =>
                        FocusScope.of(context).requestFocus(_passwordFocusNode),
                    decoration: InputDecoration(
                      labelText: "Email",
                      hintText: "example@domain.com",
                      prefixIcon: Icon(
                        Icons.alternate_email_rounded,
                        color: primaryColor,
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: primaryColor, width: 2),
                      ),
                    ),
                    validator: (v) {
                      if (v!.trim().isEmpty) return "Введите почту";
                      if (!_isValidEmail(v.trim()))
                        return "Введите корректный email адрес";
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  // --- ПЕРВОЕ ПОЛЕ: ПАРОЛЬ ---
                  TextFormField(
                    controller: _passwordController,
                    focusNode: _passwordFocusNode,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction
                        .next, // Теперь "Next", чтобы перейти к подтверждению
                    onFieldSubmitted: (_) => FocusScope.of(context).nextFocus(),
                    decoration: InputDecoration(
                      labelText: "Пароль",
                      hintText: "Минимум 6 символов",
                      prefixIcon: Icon(
                        Icons.lock_outline_rounded,
                        color: primaryColor,
                      ),
                      suffixIcon: IconButton(
                        icon: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          transitionBuilder: (child, anim) =>
                              FadeTransition(opacity: anim, child: child),
                          child: Icon(
                            _obscurePassword
                                ? Icons.visibility_off_rounded
                                : Icons.visibility_rounded,
                            key: ValueKey(_obscurePassword),
                            color: Colors.grey.shade600,
                          ),
                        ),
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: primaryColor, width: 2),
                      ),
                    ),
                    validator: (v) {
                      if (v!.isEmpty) return "Введите пароль";
                      if (v.length < 6)
                        return "Пароль слишком короткий (минимум 6)";
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // --- ВТОРОЕ ПОЛЕ: ПОДТВЕРЖДЕНИЕ ПАРОЛЯ ---
                  TextFormField(
                    controller: _confirmPasswordController,
                    obscureText:
                        _obscurePassword, // Используем ту же переменную видимости
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _handleRegister(),
                    decoration: InputDecoration(
                      labelText: "Повторите пароль",
                      hintText: "Введите пароль еще раз",
                      prefixIcon: Icon(
                        Icons.lock_reset_rounded,
                        color: primaryColor,
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: primaryColor, width: 2),
                      ),
                    ),
                    validator: (v) {
                      if (v!.isEmpty) return "Повторите пароль";
                      if (v != _passwordController.text)
                        return "Пароли не совпадают"; // ТА САМАЯ ПРОВЕРКА
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),

                  // --- КНОПКА РЕГИСТРАЦИИ ---
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _handleRegister,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: primaryColor.withOpacity(0.6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: _isLoading ? 0 : 4,
                        shadowColor: primaryColor.withOpacity(0.4),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                            )
                          : const Text(
                              "ЗАРЕГИСТРИРОВАТЬСЯ",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.0,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // --- ПЕРЕХОД К ЛОГИНУ ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Уже есть аккаунт?",
                        style: TextStyle(color: Colors.blueGrey.shade600),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        style: TextButton.styleFrom(
                          foregroundColor: primaryColor,
                        ),
                        child: const Text(
                          "Войти",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
