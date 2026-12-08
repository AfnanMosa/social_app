import 'package:flutter/material.dart';

import '../constants.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
  });

  // بيانات المستخدم بتوصل من الشاشة السابقة عن طريق الـ constructor
  final String name;
  final String email;
  final String phone;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void _goBack() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      _logout();
    }
  }

  void _logout() {
    // نمسح كل الشاشات ونرجع للوجن
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  Widget _card({required Widget child}) {
    return Expanded(
      child: Container(
        height: 100,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: AppColors.pink,
          borderRadius: BorderRadius.circular(25),
        ),
        child: child,
      ),
    );
  }

  static const _cardTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.maroon,
    height: 1.3,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ===== الجزء العلوي: الخلفية الوردية + الصورة + البيانات =====
            SizedBox(
              height: 343,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 268,
                    decoration: const BoxDecoration(
                      color: AppColors.pink,
                      borderRadius:
                          BorderRadius.vertical(bottom: Radius.circular(50)),
                    ),
                  ),

                  // سهم الرجوع
                  Positioned(
                    top: 44,
                    left: 27,
                    child: GestureDetector(
                      onTap: _goBack,
                      child: Transform.rotate(
                        angle: 3.14159265,
                        child: Image.asset(
                          'images/image/back_arrow.png',
                          width: 35,
                          height: 35,
                        ),
                      ),
                    ),
                  ),

                  // اهلا بعودتك
                  const Positioned(
                    top: 100,
                    right: 50,
                    child: Text(
                      'اهلا بعودتك!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppColors.maroon,
                        height: 1.2,
                      ),
                    ),
                  ),

                  // صورة البروفايل
                  Positioned(
                    top: 193,
                    right: 48,
                    child: Container(
                      width: 120,
                      height: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0xFFC8C3C3),
                            offset: Offset(0, 6),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: Image.asset(
                          'images/image/profile.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  // الاسم + الرصيد + الايميل + الهاتف
                  Positioned(
                    top: 193,
                    left: 24,
                    width: 190,
                    height: 150,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.maroon,
                            height: 1.3,
                          ),
                        ),
                        ShaderMask(
                          shaderCallback: (rect) => const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color(0xFFC7275A), AppColors.maroon],
                          ).createShader(rect),
                          child: const Text(
                            r'3.250$',
                            textDirection: TextDirection.ltr,
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              height: 1.3,
                            ),
                          ),
                        ),
                        Text(
                          widget.email,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.ltr,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.maroon,
                            height: 1.3,
                          ),
                        ),
                        Text(
                          widget.phone,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.ltr,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.maroon,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50),

            // ===== نشاطاتك سيدتي =====
            const Padding(
              padding: EdgeInsetsDirectional.only(start: 48),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  'نشاطاتك سيدتي',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.maroon,
                    height: 1.2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 38),

            // ===== الصف الأول من الكروت =====
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 48, end: 36),
              child: Row(
                children: [
                  // نوع البشرة
                  _card(
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('نوع البشرة:', style: _cardTitle),
                        SizedBox(height: 6),
                        Text(
                          'مختلطة',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: AppColors.maroon,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 19),
                  // قائمة المفضلة
                  _card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('قائمة المفضلة', style: _cardTitle),
                        const SizedBox(height: 8),
                        Image.asset('images/image/heart.png', width: 30),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // ===== الصف الثاني من الكروت =====
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 48, end: 36),
              child: Row(
                children: [
                  // تفضيلات المكياج والجمال
                  _card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('تفضيلات المكياج', style: _cardTitle),
                        Row(
                          children: [
                            const Text('والجمال', style: _cardTitle),
                            const Spacer(),
                            Padding(
                              padding:
                                  const EdgeInsetsDirectional.only(end: 20),
                              child: Image.asset(
                                'images/image/lipstick.png',
                                width: 30,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 19),
                  // سجل التجربة الافتراضية
                  _card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('سجل التجربة', style: _cardTitle),
                        Row(
                          children: [
                            const Text('الافتراضية', style: _cardTitle),
                            const Spacer(),
                            Padding(
                              padding:
                                  const EdgeInsetsDirectional.only(end: 2),
                              child: Image.asset(
                                'images/image/camera.png',
                                width: 30,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 31),

            // ===== زر تسجيل الخروج =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _logout,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.maroon,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'تسجيل الخروج',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
