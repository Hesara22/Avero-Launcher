import 'package:flutter/material.dart';
import '../widgets/speed_display.dart';
import '../widgets/car_display.dart';
import '../widgets/music_bar.dart';
import '../widgets/clock_display.dart';
import '../widgets/weather_display.dart';
import '../widgets/navigation_display.dart';
import '../widgets/battery_display.dart';
import '../widgets/quick_launch_sidebar.dart';


/// Calm layout: Large centered speed, car below, minimal distractions.
/// Navigation in orange card when active. Zen-like feel.
class CalmLayout extends StatelessWidget {
  const CalmLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Main content area
          Expanded(
            child: Column(
              children: [
                // Top: Clock + battery + weather
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const WeatherDisplay(compact: true),
                        const SizedBox(width: 12),
                        const BatteryDisplay(),
                      ],
                    ),
                    const ClockDisplay(),
                  ],
                ),
                const SizedBox(height: 8),
                // Navigation (only shows when active)
                const NavigationDisplay(),
                // Center: Speed large + car
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SpeedDisplay(),
                      const SizedBox(height: 4),
                      const CarDisplay(height: 160, showLabel: false),
                    ],
                  ),
                ),
                // Bottom: Music
                const MusicBar(),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Right sidebar
          const QuickLaunchSidebar(),
        ],
      ),
    );
  }
}
