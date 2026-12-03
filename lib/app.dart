import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'features/launcher/providers/app_providers.dart';
import 'features/launcher/screens/dashboard_screen.dart';

class AveroApp extends ConsumerWidget {
  const AveroApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(themeModeProvider); // rebuild on theme changes
    final isDark = ref.read(themeModeProvider.notifier).isDark;

    return MaterialApp(
      title: 'Avero',
      debugShowCheckedModeBanner: false,
      theme: isDark ? AppTheme.darkTheme : AppTheme.lightTheme,
      home: const DashboardScreen(),
    );
  }
}
