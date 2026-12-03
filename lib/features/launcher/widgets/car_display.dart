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
          child: _CarRenderWidget(
            assetPath: model.localBaseImage,
            tintColor: color?.color,
          ),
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

  Widget _buildPlaceholder() {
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
}

/// Renders a car image with color tinting.
///
/// The base car image should be WHITE/LIGHT on a TRANSPARENT background.
/// We use BlendMode.modulate which multiplies the source color with the tint:
/// - White pixels become the tint color
/// - Black pixels stay black
/// - Transparent pixels stay transparent
///
/// For very dark colors (black cars), we blend differently to preserve detail.
class _CarRenderWidget extends StatelessWidget {
  final String? assetPath;
  final Color? tintColor;

  const _CarRenderWidget({this.assetPath, this.tintColor});

  @override
  Widget build(BuildContext context) {
    if (assetPath == null) {
      return const SizedBox.shrink();
    }

    final color = tintColor ?? Colors.white;

    // For very dark colors, lighten slightly to preserve car detail
    final adjustedColor = _adjustForVisibility(color);

    return ColorFiltered(
      colorFilter: ColorFilter.mode(
        adjustedColor,
        BlendMode.modulate,
      ),
      child: Image.asset(
        assetPath!,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => Container(
          width: 300,
          height: 150,
          decoration: BoxDecoration(
            color: AppColors.darkCard,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.directions_car, size: 48, color: color),
              const SizedBox(height: 4),
              const Text(
                'Image not found',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// For very dark colors (like black), lighten them slightly so the car
  /// shape is still visible against the dark dashboard background.
  Color _adjustForVisibility(Color color) {
    final hsl = HSLColor.fromColor(color);

    // If the color is very dark (lightness < 0.15), bump it up
    if (hsl.lightness < 0.15) {
      return hsl.withLightness(0.18).toColor();
    }

    return color;
  }
}
