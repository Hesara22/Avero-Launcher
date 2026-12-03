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
/// Orange accent lighting feel.
class EmberLayout extends StatelessWidget {
  const EmberLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Top bar
          Row(
            children: [
              const BatteryDisplay(),
              const Spacer(),
              const NavigationDisplay(),
              const Spacer(),
              const ClockDisplay(),
            ],
          ),
          const SizedBox(height: 8),
          // Main content
          Expanded(
            child: Row(
              children: [
                // Left: Speed + Weather
                SizedBox(
                  width: 180,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SpeedDisplay(),
                      const SizedBox(height: 16),
                      const WeatherDisplay(),
                    ],
                  ),
                ),
                // Center: Car
                const Expanded(
                  child: Center(
                    child: CarDisplay(height: 220),
                  ),
                ),
                // Right: Sidebar
                const QuickLaunchSidebar(),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Bottom: Music
          const MusicBar(),
        ],
      ),
    );
  }
}
