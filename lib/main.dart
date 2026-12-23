import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'core/screens/theme_preview_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const FinTrackApp());
}

class FinTrackApp extends StatelessWidget {
  const FinTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FinTrack',

      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      home: const ThemePreviewScreen(),
    );
  }
}
