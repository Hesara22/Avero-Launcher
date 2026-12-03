import 'package:flutter/material.dart';
import '../widgets/speed_display.dart';
import '../widgets/car_display.dart';
import '../widgets/music_bar.dart';
import '../widgets/clock_display.dart';
import '../widgets/weather_display.dart';
import '../widgets/navigation_display.dart';
import '../widgets/battery_display.dart';
import '../widgets/quick_launch_sidebar.dart';
import '../../../core/constants/app_colors.dart';

/// Halo layout: Glowing speed arc center, weather left, car below.
class HaloLayout extends StatelessWidget {
  const HaloLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
      child: Row(
        children: [
          // Left column
          SizedBox(
            width: 150,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                BatteryDisplay(),
                SizedBox(height: 16),
                WeatherDisplay(),
                Spacer(),
                NavigationDisplay(),
                SizedBox(height: 8),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Center
          Expanded(
            child: Column(
              children: [
                const Align(
                  alignment: Alignment.topRight,
                  child: ClockDisplay(),
                ),
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Halo glow
                      Container(
                        width: 220,
                        height: 220,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              AppColors.primary.withValues(alpha: 0.08),
                              AppColors.primary.withValues(alpha: 0.02),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          SpeedDisplay(fontSize: 80),
                          SizedBox(height: 4),
                          CarDisplay(height: 130, showLabel: false),
                        ],
                      ),
                    ],
                  ),
                ),
                const MusicBar(),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const QuickLaunchSidebar(),
        ],
      ),
    );
  }
}
