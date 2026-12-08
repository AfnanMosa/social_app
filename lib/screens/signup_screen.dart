import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants.dart';
import '../validators.dart';
import '../widgets/app_text_field.dart';
import 'profile_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _signUp() {
    // ما بننتقل إلا إذا كل البيانات صحيحة
    if (!_formKey.currentState!.validate()) return;

    // نمرر بيانات المستخدم لشاشة البروفايل عن طريق الـ constructor
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ProfileScreen(
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          phone: _phoneController.text.trim(),
        ),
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
                const SizedBox(height: 115),
                SvgPicture.asset('images/image/logo_c.svg', height: 70),
                const SizedBox(height: 36),
                const Text(
                  'انظمي لعائلة Clowly',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.maroon,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 31),

                // اسم المستخدم
                AppTextField(
                  controller: _nameController,
                  hint: 'اسم المستخدم',
                  icon: Image.asset('images/image/user.png'),
                  validator: Validators.name,
                ),
                const SizedBox(height: 16),

                // البريد الالكتروني
                AppTextField(
                  controller: _emailController,
                  hint: 'البريد الالكتروني',
                  icon: Image.asset('images/image/mail.png'),
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.email,
                ),
                const SizedBox(height: 16),

                // رقم الهاتف (مطلوب بالواجب)
                AppTextField(
                  controller: _phoneController,
                  hint: 'رقم الهاتف',
                  icon: const Icon(
                    Icons.phone_outlined,
                    size: 23,
                    color: Color(0xFF222222),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: Validators.phone,
                ),
                const SizedBox(height: 16),

                // كلمة المرور
                AppTextField(
                  controller: _passwordController,
                  hint: 'كلمة المرور',
                  icon: Image.asset('images/image/lock.png'),
                  isPassword: true,
                  obscureText: _obscurePassword,
                  onToggleVisibility: () {
                    setState(() => _obscurePassword = !_obscurePassword);
                  },
                  validator: Validators.password,
                ),
                const SizedBox(height: 16),

                // تأكيد كلمة المرور
                AppTextField(
                  controller: _confirmController,
                  hint: 'تأكيد كلمة المرور',
                  icon: Image.asset('images/image/lock.png'),
                  isPassword: true,
                  obscureText: _obscureConfirm,
                  onToggleVisibility: () {
                    setState(() => _obscureConfirm = !_obscureConfirm);
                  },
                  validator: (v) =>
                      Validators.confirmPassword(v, _passwordController.text),
                ),
                const SizedBox(height: 46),

                // زر إنشاء حساب
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _signUp,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.maroon,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'انشاء حساب',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        height: 1.2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // لديك حساب بالفعل؟ ← رجوع للوجن
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Text(
                    'لديك حساب بالفعل؟',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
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
