import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../launcher/providers/app_providers.dart';
import '../../car_selection/screens/brand_selection_screen.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final carState = ref.watch(selectedCarProvider);
    final themeMode = ref.watch(themeModeProvider);
    final layout = ref.watch(dashboardLayoutProvider);
    final headlights = ref.watch(headlightsProvider);

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.darkSurface,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // Vehicle
          const _SectionHeader(title: 'Vehicle'),
          _SettingsTile(
            icon: Icons.directions_car,
            title: 'Selected Car',
            subtitle: carState.hasSelection ? carState.carModel!.displayName : 'No car selected',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const BrandSelectionScreen()),
            ),
          ),
          const SizedBox(height: 8),
          _SettingsTile(
            icon: Icons.lightbulb,
            title: 'Headlights',
            subtitle: headlights ? 'On' : 'Off',
            trailing: Switch(
              value: headlights,
              onChanged: (_) => ref.read(headlightsProvider.notifier).toggle(),
              activeTrackColor: AppColors.primary,
            ),
          ),

          const SizedBox(height: 24),

          // Layout
          const _SectionHeader(title: 'Dashboard Layout'),
          _LayoutPicker(
            selected: layout,
            onSelect: (l) => ref.read(dashboardLayoutProvider.notifier).setLayout(l),
          ),

          const SizedBox(height: 24),

          // Display
          const _SectionHeader(title: 'Display'),
          _SettingsTile(
            icon: Icons.brightness_6,
            title: 'Theme',
            subtitle: _themeModeLabel(themeMode),
            onTap: () => _showThemePicker(context, ref),
          ),

          const SizedBox(height: 24),

          // About
          const _SectionHeader(title: 'About'),
          _SettingsTile(
            icon: Icons.info_outline,
            title: AppConstants.appName,
            subtitle: 'Version ${AppConstants.appVersion}',
          ),
        ],
      ),
    );
  }

  String _themeModeLabel(String mode) {
    switch (mode) {
      case 'dark': return 'Always Dark';
      case 'light': return 'Always Light';
      case 'auto': return 'Auto (time-based)';
      default: return mode;
    }
  }

  void _showThemePicker(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.darkSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('Theme Mode', style: TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.w600)),
            ),
            for (final entry in {'dark': 'Always Dark', 'light': 'Always Light', 'auto': 'Auto (time-based)'}.entries)
              ListTile(
                leading: Icon(
                  entry.key == 'dark' ? Icons.dark_mode : entry.key == 'light' ? Icons.light_mode : Icons.brightness_auto,
                  color: AppColors.textPrimary,
                ),
                title: Text(entry.value, style: const TextStyle(color: AppColors.textPrimary)),
                onTap: () {
                  ref.read(themeModeProvider.notifier).setMode(entry.key);
                  Navigator.pop(context);
                },
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(title, style: const TextStyle(color: AppColors.primary, fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 1)),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;

  const _SettingsTile({required this.icon, required this.title, required this.subtitle, this.onTap, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.darkCard,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(icon, color: AppColors.textSecondary, size: 24),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w500)),
                    Text(subtitle, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                  ],
                ),
              ),
              if (trailing != null) trailing!
              else if (onTap != null) const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}

class _LayoutPicker extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelect;

  const _LayoutPicker({required this.selected, required this.onSelect});

  static const _layouts = [
    ('ember', 'Ember', Icons.local_fire_department, 'Speed + weather left, car center'),
    ('halo', 'Halo', Icons.blur_circular, 'Glowing speed arc, centered'),
    ('classic', 'Classic', Icons.dashboard, 'Traditional speedometer layout'),
    ('horizon', 'Horizon', Icons.landscape, 'Glass speed overlay, panoramic'),
    ('calm', 'Calm', Icons.spa, 'Large speed, minimal distractions'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _layouts.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final (id, name, icon, desc) = _layouts[index];
          final isSelected = id == selected;

          return GestureDetector(
            onTap: () => onSelect(id),
            child: Container(
              width: 140,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary.withValues(alpha: 0.15) : AppColors.darkCard,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.darkBorder,
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(icon, color: isSelected ? AppColors.primary : AppColors.textSecondary, size: 20),
                      const SizedBox(width: 6),
                      Text(name, style: TextStyle(
                        color: isSelected ? AppColors.primary : AppColors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      )),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(desc, style: const TextStyle(color: AppColors.textSecondary, fontSize: 10), maxLines: 2),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
