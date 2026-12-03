import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../car_selection/screens/brand_selection_screen.dart';
import '../../settings/screens/settings_screen.dart';
import '../screens/app_drawer_screen.dart';

class QuickLaunchSidebar extends ConsumerWidget {
  const QuickLaunchSidebar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLauncher = ref.watch(appLauncherServiceProvider);

    return Container(
      width: 64,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.darkSurface.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _SidebarButton(
            icon: Icons.apps,
            label: 'Apps',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AppDrawerScreen()),
            ),
          ),
          _SidebarButton(
            icon: Icons.map,
            label: 'Maps',
            onTap: () => appLauncher.launchGoogleMaps(),
          ),
          _SidebarButton(
            icon: Icons.phone,
            label: 'Phone',
            onTap: () => appLauncher.launchPhone(),
          ),
          _SidebarButton(
            icon: Icons.directions_car,
            label: 'Car',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const BrandSelectionScreen()),
            ),
          ),
          _SidebarButton(
            icon: Icons.settings,
            label: 'Settings',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SidebarButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppConstants.minTouchTarget,
      height: AppConstants.minTouchTarget,
      child: IconButton(
        icon: Icon(icon, color: AppColors.textSecondary, size: 26),
        onPressed: onTap,
        tooltip: label,
        padding: EdgeInsets.zero,
      ),
    );
  }
}
