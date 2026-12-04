import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'core/app_colors.dart';
import 'core/firebase_bootstrap.dart';
class VetementsApp extends StatelessWidget {
  const VetementsApp({super.key, required this.authenticatedHomeBuilder});

  // L'application ne depend pas directement de l'ecran des vetements.
  final Widget Function(User user) authenticatedHomeBuilder;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atelier',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.canvas,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.accent,
          primary: AppColors.accent,
          surface: AppColors.canvas,
        ),
        fontFamily: 'Roboto',
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFE8E2DA)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFE8E2DA)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
          ),
        ),
      ),
      home: FirebaseBootstrap(authenticatedHomeBuilder: authenticatedHomeBuilder),
    );
  }
}
