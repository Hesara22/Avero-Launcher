import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';
import '../../../core/constants/app_colors.dart';

class SpeedDisplay extends ConsumerWidget {
  const SpeedDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final speedAsync = ref.watch(speedStreamProvider);

    return speedAsync.when(
      data: (speed) => _buildSpeed(speed.round()),
      loading: () => _buildSpeed(0),
      error: (_, _) => _buildSpeed(0, hasError: true),
    );
  }

  Widget _buildSpeed(int speed, {bool hasError = false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$speed',
          style: const TextStyle(
            fontSize: 96,
            fontWeight: FontWeight.w700,
            color: AppColors.speedText,
            height: 1.0,
            letterSpacing: -4,
          ),
        ),
        Text(
          'km/h',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w400,
            color: hasError ? AppColors.error : AppColors.speedUnit,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }
}
