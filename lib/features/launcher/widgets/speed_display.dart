import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';
import '../../../core/constants/app_colors.dart';

class SpeedDisplay extends ConsumerWidget {
  final double fontSize;
  const SpeedDisplay({super.key, this.fontSize = 96});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final speedAsync = ref.watch(speedStreamProvider);

    return speedAsync.when(
      data: (speed) => _AnimatedSpeed(speed: speed.round(), fontSize: fontSize),
      loading: () => _AnimatedSpeed(speed: 0, fontSize: fontSize),
      error: (_, _) => _AnimatedSpeed(speed: 0, fontSize: fontSize, hasError: true),
    );
  }
}

class _AnimatedSpeed extends StatelessWidget {
  final int speed;
  final double fontSize;
  final bool hasError;

  const _AnimatedSpeed({
    required this.speed,
    required this.fontSize,
    this.hasError = false,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: speed, end: speed),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      builder: (context, value, _) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.speedText,
                  AppColors.speedText.withValues(alpha: 0.8),
                ],
              ).createShader(bounds),
              child: Text(
                '$value',
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  height: 1.0,
                  letterSpacing: -4,
                  shadows: [
                    Shadow(
                      color: AppColors.primary.withValues(alpha: 0.3),
                      blurRadius: 20,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 2),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
              decoration: BoxDecoration(
                color: (hasError ? AppColors.error : AppColors.primary).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'km/h',
                style: TextStyle(
                  fontSize: fontSize * 0.16,
                  fontWeight: FontWeight.w600,
                  color: hasError ? AppColors.error : AppColors.speedUnit,
                  letterSpacing: 3,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
