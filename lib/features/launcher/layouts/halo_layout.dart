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

/// Halo layout: Glowing speed arc center, weather left, car below, music dock.
class HaloLayout extends StatelessWidget {
  const HaloLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Left column: Weather + Navigation
          SizedBox(
            width: 160,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const BatteryDisplay(),
                const SizedBox(height: 12),
                const WeatherDisplay(),
                const Spacer(),
                const NavigationDisplay(),
                const Spacer(),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Center: Speed arc + car + music
          Expanded(
            child: Column(
              children: [
                const ClockDisplay(),
                const SizedBox(height: 8),
                // Speed with halo effect
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Halo glow behind speed
                      Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              blurRadius: 60,
                              spreadRadius: 20,
                            ),
                          ],
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SpeedDisplay(),
                          const SizedBox(height: 8),
                          const CarDisplay(height: 140, showLabel: false),
                        ],
                      ),
                    ],
                  ),
                ),
                const MusicBar(),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Right sidebar
          const QuickLaunchSidebar(),
        ],
      ),
    );
  }
}
