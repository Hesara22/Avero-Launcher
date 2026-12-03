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

/// Horizon layout: Speed overlaid with glass effect, car prominent, panoramic feel.
class HorizonLayout extends StatelessWidget {
  const HorizonLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Subtle gradient background
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF0D1117),
                  Color(0xFF161B22),
                  Color(0xFF0D1117),
                ],
              ),
            ),
          ),
        ),
        // Horizon line
        Positioned(
          left: 0,
          right: 0,
          top: MediaQuery.of(context).size.height * 0.55,
          child: Container(
            height: 1,
            color: AppColors.darkBorder.withValues(alpha: 0.3),
          ),
        ),
        // Content
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Top bar
              Row(
                children: [
                  const WeatherDisplay(compact: true),
                  const SizedBox(width: 8),
                  const BatteryDisplay(),
                  const Spacer(),
                  const ClockDisplay(),
                ],
              ),
              const SizedBox(height: 8),
              // Navigation card
              const Align(
                alignment: Alignment.centerLeft,
                child: NavigationDisplay(),
              ),
              // Main: Car + speed overlay
              Expanded(
                child: Row(
                  children: [
                    // Glass speed display
                    Expanded(
                      flex: 2,
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.1),
                            ),
                          ),
                          child: const SpeedDisplay(),
                        ),
                      ),
                    ),
                    // Car
                    const Expanded(
                      flex: 3,
                      child: Center(
                        child: CarDisplay(height: 220, showLabel: false),
                      ),
                    ),
                    const QuickLaunchSidebar(),
                  ],
                ),
              ),
              const MusicBar(),
            ],
          ),
        ),
      ],
    );
  }
}
