import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';
import '../../../core/constants/app_colors.dart';

class CarDisplay extends ConsumerWidget {
  const CarDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final carState = ref.watch(selectedCarProvider);

    if (!carState.hasSelection) {
      return _buildPlaceholder();
    }

    final model = carState.carModel!;
    final color = carState.colorVariant;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Car image with color tint
        SizedBox(
          height: 200,
          child: _buildCarImage(model.localBaseImage, color?.color),
        ),
        const SizedBox(height: 12),
        // Car name
        Text(
          model.displayName,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
            letterSpacing: 1,
          ),
        ),
        if (model.yearRange.isNotEmpty)
          Text(
            model.yearRange,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.speedUnit,
            ),
          ),
      ],
    );
  }

  Widget _buildCarImage(String? assetPath, Color? tintColor) {
    if (assetPath == null) {
      return _buildPlaceholderCar();
    }

    // Try to load asset image, fall back to placeholder
    return ColorFiltered(
      colorFilter: ColorFilter.mode(
        tintColor ?? Colors.white,
        BlendMode.modulate,
      ),
      child: Image.asset(
        assetPath,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => _buildPlaceholderCar(),
      ),
    );
  }

  Widget _buildPlaceholderCar() {
    return Container(
      width: 300,
      height: 150,
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.darkBorder, width: 1),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.directions_car, size: 64, color: AppColors.textSecondary),
          SizedBox(height: 8),
          Text(
            'No car selected',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholder() {
    return _buildPlaceholderCar();
  }
}
