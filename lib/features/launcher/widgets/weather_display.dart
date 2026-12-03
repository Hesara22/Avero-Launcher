import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';
import '../../../core/constants/app_colors.dart';

class WeatherDisplay extends ConsumerWidget {
  final bool compact;
  const WeatherDisplay({super.key, this.compact = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherAsync = ref.watch(weatherStreamProvider);

    return weatherAsync.when(
      data: (weather) {
        if (!weather.hasData) return const SizedBox.shrink();
        if (compact) return _buildCompact(weather);
        return _buildFull(weather);
      },
      loading: () => const SizedBox.shrink(),
      error: (_, _) => const SizedBox.shrink(),
    );
  }

  Widget _buildCompact(dynamic weather) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(weather.weatherIcon, color: AppColors.textSecondary, size: 20),
        const SizedBox(width: 4),
        Text(
          weather.temperatureDisplay,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildFull(dynamic weather) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.darkSurface.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(weather.weatherIcon, color: AppColors.primary, size: 28),
              const SizedBox(width: 8),
              Text(
                weather.temperatureDisplay,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            weather.condition,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
          if (weather.location.isNotEmpty)
            Text(
              weather.location,
              style: const TextStyle(
                color: AppColors.speedUnit,
                fontSize: 11,
              ),
            ),
        ],
      ),
    );
  }
}
