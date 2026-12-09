import 'package:flutter/material.dart';

import 'screens/home_page.dart';
import 'theme/app_colors.dart';

void main() => runApp(const PermisosApp());

class PermisosApp extends StatelessWidget {
  const PermisosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reporte de Campo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.emerald,
          primary: AppColors.emerald,
        ),
        scaffoldBackgroundColor: AppColors.bg,
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.deep,
          contentTextStyle: const TextStyle(color: Colors.white, fontSize: 14),
          actionTextColor: AppColors.mint,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      home: const HomePage(),
    );
  }
}
