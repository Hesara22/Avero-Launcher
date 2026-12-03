import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';
import '../../../core/constants/app_colors.dart';
import '../../car_selection/screens/brand_selection_screen.dart';
import '../../settings/screens/settings_screen.dart';
import '../screens/app_drawer_screen.dart';

class QuickLaunchSidebar extends ConsumerWidget {
  const QuickLaunchSidebar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLauncher = ref.watch(appLauncherServiceProvider);

    return Container(
      width: 60,
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.darkSurface.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.darkBorder.withValues(alpha: 0.2),
          width: 0.5,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _SidebarButton(
            icon: Icons.apps_rounded,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AppDrawerScreen()),
            ),
          ),
          _SidebarButton(
            icon: Icons.map_rounded,
            onTap: () => appLauncher.launchGoogleMaps(),
          ),
          _SidebarButton(
            icon: Icons.phone_rounded,
            onTap: () => appLauncher.launchPhone(),
          ),
          _SidebarButton(
            icon: Icons.directions_car_rounded,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const BrandSelectionScreen()),
            ),
          ),
          _SidebarButton(
            icon: Icons.tune_rounded,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _SidebarButton({required this.icon, required this.onTap});

  @override
  State<_SidebarButton> createState() => _SidebarButtonState();
}

class _SidebarButtonState extends State<_SidebarButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: _pressed
              ? AppColors.primary.withValues(alpha: 0.2)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          widget.icon,
          color: _pressed ? AppColors.primary : AppColors.textSecondary.withValues(alpha: 0.6),
          size: 24,
        ),
      ),
    );
  }
}
