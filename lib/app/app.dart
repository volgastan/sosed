import 'package:flutter/material.dart';
import 'routes.dart'; // Импортируем маршруты
import '../core/constants/colors.dart';

class SosedApp extends StatelessWidget {
  const SosedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Сосед',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 2,
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.light,
      initialRoute: AppRoutes.home,
      routes: AppRoutes.routes, // Используем статические маршруты
      debugShowCheckedModeBanner: false,
    );
  }
}
