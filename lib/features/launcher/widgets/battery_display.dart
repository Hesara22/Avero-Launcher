import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';
import '../../../core/constants/app_colors.dart';

class BatteryDisplay extends ConsumerWidget {
  const BatteryDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sysAsync = ref.watch(systemInfoStreamProvider);

    return sysAsync.when(
      data: (info) {
        if (!info.hasBattery) return const SizedBox.shrink();
        return _buildBattery(info.batteryLevel, info.isCharging);
      },
      loading: () => const SizedBox.shrink(),
      error: (_, _) => const SizedBox.shrink(),
    );
  }

  Widget _buildBattery(int level, bool charging) {
    final color = level <= 20
        ? AppColors.error
        : level <= 50
            ? AppColors.warning
            : AppColors.success;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (charging)
          const Icon(Icons.bolt, color: AppColors.warning, size: 14),
        Icon(
          _batteryIcon(level),
          color: color,
          size: 18,
        ),
        const SizedBox(width: 4),
        Text(
          '$level%',
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  IconData _batteryIcon(int level) {
    if (level >= 90) return Icons.battery_full;
    if (level >= 70) return Icons.battery_5_bar;
    if (level >= 50) return Icons.battery_4_bar;
    if (level >= 30) return Icons.battery_3_bar;
    if (level >= 15) return Icons.battery_2_bar;
    return Icons.battery_1_bar;
  }
}
