import 'package:flutter/material.dart';
import '../widgets/speed_display.dart';
import '../widgets/car_display.dart';
import '../widgets/music_bar.dart';
import '../widgets/clock_display.dart';
import '../widgets/weather_display.dart';
import '../widgets/navigation_display.dart';
import '../widgets/battery_display.dart';
import '../widgets/quick_launch_sidebar.dart';

/// Classic layout: Traditional — speed left, car right, top info bar.
class ClassicLayout extends StatelessWidget {
  const ClassicLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 12, 12),
      child: Column(
        children: [
          // Top info bar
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
          const SizedBox(height: 8),
          // Main
          Expanded(
            child: Row(
              children: [
                const Expanded(
                  flex: 2,
                  child: Center(child: SpeedDisplay()),
                ),
                const Expanded(
                  flex: 3,
                  child: Center(child: CarDisplay(height: 210)),
                ),
                const QuickLaunchSidebar(),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const MusicBar(),
        ],
      ),
    );
  }
}
