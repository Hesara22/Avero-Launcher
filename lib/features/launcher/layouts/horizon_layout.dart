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

/// Horizon layout: Glass speed overlay, panoramic feel with gradient horizon.
class HorizonLayout extends StatelessWidget {
  const HorizonLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        // Background gradient with horizon line
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 0.5, 0.52, 1.0],
                colors: [
                  Color(0xFF0A0E14),
                  Color(0xFF111820),
                  Color(0xFF0F1318),
                  Color(0xFF080B10),
                ],
              ),
            ),
          ),
        ),
        // Subtle horizon glow
        Positioned(
          left: 0,
          right: 0,
          top: screenHeight * 0.48,
          child: Container(
            height: 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  AppColors.primary.withValues(alpha: 0.15),
                  AppColors.primary.withValues(alpha: 0.08),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        // Content
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 12, 12),
          child: Column(
            children: [
              Row(
                children: [
                  const WeatherDisplay(compact: true),
                  const SizedBox(width: 8),
                  const BatteryDisplay(),
                  const Spacer(),
                  const ClockDisplay(),
                ],
              ),
              const SizedBox(height: 4),
              const Align(
                alignment: Alignment.centerLeft,
                child: NavigationDisplay(),
              ),
              Expanded(
                child: Row(
                  children: [
                    // Glass speed
                    Expanded(
                      flex: 2,
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.04),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.08),
                              width: 0.5,
                            ),
                          ),
                          child: const SpeedDisplay(fontSize: 88),
                        ),
                      ),
                    ),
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
