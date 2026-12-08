import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/splash_screen.dart';

void main() {
  runApp(const ClowlyApp());
}

class ClowlyApp extends StatelessWidget {
  const ClowlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clowly',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFAD2DA),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF61132C)),
        // خط Cairo للعربي (قريب من خط التصميم)
        textTheme: GoogleFonts.cairoTextTheme(),
      ),
      // التطبيق كله من اليمين لليسار (عربي)
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child!,
      ),
      home: const SplashScreen(),
    );
  }
}
