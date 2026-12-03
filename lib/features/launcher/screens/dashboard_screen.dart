import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/speed_display.dart';
import '../widgets/car_display.dart';
import '../widgets/music_bar.dart';
import '../widgets/clock_display.dart';
import '../providers/app_providers.dart';
import '../../car_selection/screens/brand_selection_screen.dart';
import '../../settings/screens/settings_screen.dart';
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
    // Immersive mode for head unit
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final carState = ref.watch(selectedCarProvider);

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: Stack(
          children: [
            // Main content
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Top bar: settings + clock
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Settings button
                      IconButton(
                        icon: const Icon(
                          Icons.settings,
                          color: AppColors.textSecondary,
                          size: 28,
                        ),
                        onPressed: () => _openSettings(context),
                      ),
                      const ClockDisplay(),
                    ],
                  ),

                  // Center content: speed + car
                  Expanded(
                    child: Row(
                      children: [
                        // Speed display (left side)
                        const Expanded(
                          flex: 2,
                          child: Center(child: SpeedDisplay()),
                        ),

                        // Car display (center-right)
                        Expanded(
                          flex: 3,
                          child: GestureDetector(
                            onTap: carState.hasSelection
                                ? null
                                : () => _openCarSelection(context),
                            onLongPress: () => _openCarSelection(context),
                            child: const Center(child: CarDisplay()),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Music bar (bottom)
                  const MusicBar(),
                ],
              ),
            ),

            // "Select car" prompt if no car selected
            if (!carState.hasSelection)
              Positioned(
                bottom: 100,
                left: 0,
                right: 0,
                child: Center(
                  child: TextButton.icon(
                    onPressed: () => _openCarSelection(context),
                    icon: const Icon(Icons.add_circle_outline,
                        color: AppColors.primary),
                    label: const Text(
                      'Tap to select your car',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _openCarSelection(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const BrandSelectionScreen()),
    );
  }

  void _openSettings(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const SettingsScreen()),
    );
  }
}
