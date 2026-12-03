import 'package:flutter/material.dart';
import '../widgets/speed_display.dart';
import '../widgets/car_display.dart';
import '../widgets/music_bar.dart';
import '../widgets/clock_display.dart';
import '../widgets/weather_display.dart';
import '../widgets/navigation_display.dart';
import '../widgets/battery_display.dart';
import '../widgets/quick_launch_sidebar.dart';


/// Classic layout: Traditional speedometer center-left, car right, clean & simple.
class ClassicLayout extends StatelessWidget {
  const ClassicLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Top bar
          Row(
            children: [
              const WeatherDisplay(compact: true),
              const SizedBox(width: 12),
              const BatteryDisplay(),
              const Spacer(),
              const NavigationDisplay(),
              const Spacer(),
              const ClockDisplay(),
            ],
          ),
          const SizedBox(height: 12),
          // Main content
          Expanded(
            child: Row(
              children: [
                // Left: Big speed
                const Expanded(
                  flex: 2,
                  child: Center(child: SpeedDisplay()),
                ),
                // Center: Car
                const Expanded(
                  flex: 3,
                  child: Center(
                    child: CarDisplay(height: 200),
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
