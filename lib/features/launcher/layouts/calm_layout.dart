import 'package:flutter/material.dart';
import '../widgets/speed_display.dart';
import '../widgets/car_display.dart';
import '../widgets/music_bar.dart';
import '../widgets/clock_display.dart';
import '../widgets/weather_display.dart';
import '../widgets/navigation_display.dart';
import '../widgets/battery_display.dart';
import '../widgets/quick_launch_sidebar.dart';

/// Calm layout: Large centered speed, car below, minimal zen-like feel.
class CalmLayout extends StatelessWidget {
  const CalmLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 12, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                // Top bar
                Row(
                  children: [
                    const WeatherDisplay(compact: true),
                    const SizedBox(width: 12),
                    const BatteryDisplay(),
                    const Spacer(),
                    const ClockDisplay(compact: true),
                  ],
                ),
                const SizedBox(height: 8),
                // Nav (only shows when active)
                const NavigationDisplay(),
                // Center: speed + car stacked
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      SpeedDisplay(fontSize: 110),
                      SizedBox(height: 2),
                      CarDisplay(height: 140, showLabel: false),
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
