import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/services/app_launcher_service.dart';

class AppDrawerScreen extends ConsumerWidget {
  const AppDrawerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appsAsync = ref.watch(installedAppsProvider);
    final appLauncher = ref.watch(appLauncherServiceProvider);

    return Scaffold(
      backgroundColor: AppColors.darkBackground.withValues(alpha: 0.95),
      appBar: AppBar(
        title: const Text(
          'Apps',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppColors.darkSurface,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: appsAsync.when(
        data: (apps) => _buildAppGrid(apps, appLauncher),
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
        error: (_, _) => const Center(
          child: Text(
            'Could not load apps',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
      ),
    );
  }

  Widget _buildAppGrid(List<InstalledApp> apps, AppLauncherService launcher) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 6,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.85,
        ),
        itemCount: apps.length,
        itemBuilder: (context, index) {
          final app = apps[index];
          return _AppTile(
            app: app,
            onTap: () {
              launcher.launchApp(app.packageName);
              Navigator.of(context).pop();
            },
          );
        },
      ),
    );
  }
}

class _AppTile extends StatelessWidget {
  final InstalledApp app;
  final VoidCallback onTap;

  const _AppTile({required this.app, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.darkCard,
              borderRadius: BorderRadius.circular(12),
            ),
            child: app.icon != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.memory(app.icon!, fit: BoxFit.cover),
                  )
                : const Icon(
                    Icons.android,
                    color: AppColors.textSecondary,
                    size: 28,
                  ),
          ),
          const SizedBox(height: 6),
          Text(
            app.label,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 11,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
