import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:global_status/app/core/favorites_controller.dart';
import 'package:global_status/app/routes/app_pages.dart';
import 'package:global_status/app/routes/app_routes.dart';

void main() {
  Get.put<FavoritesController>(FavoritesController());
  runApp(const MovieApp());
}

/// Punto de entrada de la aplicación MovieApp con GetX.
class MovieApp extends StatelessWidget {
  const MovieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'MovieApp',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.home,
      getPages: AppPages.routes,
    );
  }

  static ThemeData _buildTheme(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    final ColorScheme scheme = isDark
        ? ColorScheme.dark(
            primary: const Color(0xFF6366F1),
            secondary: const Color(0xFFF59E0B),
            surface: const Color(0xFF1E1B4B),
            onPrimary: Colors.white,
            onSecondary: Colors.black87,
            onSurface: Colors.white,
            onSurfaceVariant: Colors.white70,
          )
        : ColorScheme.fromSeed(
            seedColor: const Color(0xFF4F46E5),
            primary: const Color(0xFF4F46E5),
            secondary: const Color(0xFFF59E0B),
            brightness: Brightness.light,
          );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 4,
        backgroundColor: isDark ? scheme.surface : scheme.primary,
        foregroundColor: isDark ? scheme.onSurface : Colors.white,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: isDark ? scheme.onSurface : Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: isDark ? 2 : 4,
        shadowColor: Colors.black26,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      chipTheme: ChipThemeData(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
