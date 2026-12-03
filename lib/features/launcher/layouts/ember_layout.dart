import 'package:flutter/material.dart';
import '../widgets/speed_display.dart';
import '../widgets/car_display.dart';
import '../widgets/music_bar.dart';
import '../widgets/clock_display.dart';
import '../widgets/weather_display.dart';
import '../widgets/navigation_display.dart';
import '../widgets/battery_display.dart';
import '../widgets/quick_launch_sidebar.dart';

/// Ember layout: Big speed + weather on left, car center, sidebar right, music bottom.
class EmberLayout extends StatelessWidget {
  const EmberLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 12, 12),
      child: Column(
        children: [
          // Top bar: battery, nav, clock
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BatteryDisplay(),
              const SizedBox(width: 16),
              const Expanded(child: Center(child: NavigationDisplay())),
              const SizedBox(width: 16),
              const ClockDisplay(),
            ],
          ),
          const SizedBox(height: 4),
          // Main content
          Expanded(
            child: Row(
              children: [
                // Left: Speed + Weather stacked
                SizedBox(
                  width: 190,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      SpeedDisplay(),
                      SizedBox(height: 20),
                      WeatherDisplay(),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                // Center: Car display
                const Expanded(
                  child: Center(
                    child: CarDisplay(height: 230),
                  ),
                ),
                const SizedBox(width: 8),
                // Right: Quick launch sidebar
                const QuickLaunchSidebar(),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Bottom: Music bar
          const MusicBar(),
        ],
      ),
    );
  }
}
