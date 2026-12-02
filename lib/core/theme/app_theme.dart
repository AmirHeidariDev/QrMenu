import 'package:material_ui/material_ui.dart';
import 'package:qrmenu/core/theme/app_colors.dart';

class AppTheme {
  // جلوگیری از ساخت نمونه از کلاس
  AppTheme._();

  // تم روشن برنامه
  static final ThemeData light = ThemeData(
    // فعال‌سازی طراحی Material 3
    useMaterial3: true,

    // فونت پیش‌فرض تمام برنامه
    fontFamily: 'Vazirmatn',

    // رنگ‌بندی کلی برنامه
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary, brightness: Brightness.light),

    // رنگ پس‌زمینه صفحات
    scaffoldBackgroundColor: AppColors.background,

    // تنظیمات نوار بالای صفحات
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.textPrimary,
      centerTitle: false,
      elevation: 0,
    ),

    // تنظیمات متن‌های برنامه
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 16, color: AppColors.textPrimary),
      bodyMedium: TextStyle(fontSize: 14, color: AppColors.textPrimary),
      bodySmall: TextStyle(fontSize: 12, color: AppColors.textSecondary),
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
      titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
    ),
  );
}
