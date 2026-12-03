import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';
import '../layouts/ember_layout.dart';
import '../layouts/halo_layout.dart';
import '../layouts/classic_layout.dart';
import '../layouts/horizon_layout.dart';
import '../layouts/calm_layout.dart';
import '../../car_selection/screens/brand_selection_screen.dart';
import '../../../core/constants/app_colors.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final carState = ref.watch(selectedCarProvider);
    final layout = ref.watch(dashboardLayoutProvider);

    // If no car selected, show selection prompt
    if (!carState.hasSelection) {
      return _buildCarSelectionPrompt();
    }

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _buildLayout(layout),
        ),
      ),
    );
  }

  Widget _buildLayout(String layout) {
    switch (layout) {
      case 'ember':
        return const EmberLayout(key: ValueKey('ember'));
      case 'halo':
        return const HaloLayout(key: ValueKey('halo'));
      case 'classic':
        return const ClassicLayout(key: ValueKey('classic'));
      case 'horizon':
        return const HorizonLayout(key: ValueKey('horizon'));
      case 'calm':
        return const CalmLayout(key: ValueKey('calm'));
      default:
        return const EmberLayout(key: ValueKey('ember'));
    }
  }

  Widget _buildCarSelectionPrompt() {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.directions_car,
              size: 80,
              color: AppColors.primary,
            ),
            const SizedBox(height: 24),
            const Text(
              'Welcome to Avero',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 28,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Select your vehicle to get started',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                    builder: (_) => const BrandSelectionScreen()),
              ),
              icon: const Icon(Icons.add),
              label: const Text('Select Your Car'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
