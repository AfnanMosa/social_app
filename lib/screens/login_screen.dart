import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants.dart';
import '../validators.dart';
import '../widgets/app_text_field.dart';
import 'profile_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true; // إخفاء/إظهار كلمة المرور

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _togglePassword() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }

  void _login() {
    // إذا في خطأ بأي حقل، ما بننتقل
    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim();

    // شاشة اللوجن ما فيها اسم ولا هاتف، فبناخد الاسم من الايميل
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProfileScreen(
          name: email.split('@').first,
          email: email,
          phone: 'غير متوفر',
        ),
      ),
    );
  }

  void _showSoon(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Widget _socialButton(String asset) {
    return GestureDetector(
      onTap: () => _showSoon('قريباً'),
      child: Container(
        width: 50,
        height: 50,
        padding: const EdgeInsets.all(7.5),
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Color(0x1A000000),
              offset: Offset(0, 2),
              blurRadius: 4,
            ),
          ],
        ),
        child: Image.asset(asset),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pink,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 17),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 140),
                SvgPicture.asset('images/image/logo_c.svg', height: 70),
                const SizedBox(height: 16),
                const Text(
                  'اهلاً بك مجدداً',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w300,
                    color: AppColors.maroon,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 15),

                // البريد الالكتروني
                AppTextField(
                  controller: _emailController,
                  hint: 'أدخل البريد الالكتروني',
                  icon: Image.asset('images/image/mail.png'),
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.email,
                  fillColor: const Color.fromRGBO(255, 255, 255, 0.8),
                ),
                const SizedBox(height: 16),

                // كلمة المرور
                AppTextField(
                  controller: _passwordController,
                  hint: 'أدخل كلمة المرور',
                  icon: Image.asset('images/image/lock.png'),
                  isPassword: true,
                  obscureText: _obscurePassword,
                  onToggleVisibility: _togglePassword,
                  validator: Validators.password,
                  fillColor: const Color.fromRGBO(255, 255, 255, 0.8),
                ),
                const SizedBox(height: 14),

                // نسيت كلمة المرور
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () => _showSoon('ميزة استعادة كلمة المرور قريباً'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.maroon,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 6),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'نسيت كلمة المرور؟',
                      style: TextStyle(fontSize: 14, height: 1.2),
                    ),
                  ),
                ),
                const SizedBox(height: 26),

                // زر تسجيل الدخول
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.maroon,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'تسجيل الدخول',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w300,
                        height: 1.2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 26),

                // سجل عبر
                Row(
                  children: [
                    const Expanded(
                      child: Divider(color: AppColors.maroon, thickness: 1),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'سجل عبر',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w300,
                          color: AppColors.maroon,
                          height: 1.2,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Divider(color: AppColors.maroon, thickness: 1),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // أزرار فيسبوك وجوجل (LTR عشان فيسبوك يظهر يسار وجوجل يمين)
                Row(
                  textDirection: TextDirection.ltr,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _socialButton('images/image/facebook.png'),
                    const SizedBox(width: 37),
                    _socialButton('images/image/google.png'),
                  ],
                ),
                const SizedBox(height: 36),

                // ليس لديك حساب؟
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SignUpScreen()),
                    );
                  },
                  child: const Text.rich(
                    TextSpan(
                      text: 'ليس لديك حساب؟ ',
                      children: [
                        TextSpan(
                          text: 'سجلي الان',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                      color: AppColors.maroon,
                      height: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
