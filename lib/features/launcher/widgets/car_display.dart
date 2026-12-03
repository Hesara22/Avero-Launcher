import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';
import '../../../core/constants/app_colors.dart';

class CarDisplay extends ConsumerWidget {
  final double height;
  final bool showLabel;
  const CarDisplay({super.key, this.height = 200, this.showLabel = true});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final carState = ref.watch(selectedCarProvider);
    final headlightsOn = ref.watch(headlightsProvider);

    if (!carState.hasSelection) {
      return _buildPlaceholder();
    }

    final model = carState.carModel!;
    final color = carState.colorVariant;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: height,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Base car with color tint
              _CarRenderWidget(
                assetPath: model.localBaseImage,
                tintColor: color?.color,
              ),
              // Headlight glow effect
              if (headlightsOn)
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  child: _HeadlightGlow(color: color?.color),
                ),
            ],
          ),
        ),
        if (showLabel) ...[
          const SizedBox(height: 8),
          Text(
            model.displayName,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
              letterSpacing: 1,
            ),
          ),
        ],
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

class _CarRenderWidget extends StatelessWidget {
  final String? assetPath;
  final Color? tintColor;

  const _CarRenderWidget({this.assetPath, this.tintColor});

  @override
  Widget build(BuildContext context) {
    if (assetPath == null) return const SizedBox.shrink();

    final color = tintColor ?? Colors.white;
    final adjustedColor = _adjustForVisibility(color);

    return ColorFiltered(
      colorFilter: ColorFilter.mode(adjustedColor, BlendMode.modulate),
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

  Color _adjustForVisibility(Color color) {
    final hsl = HSLColor.fromColor(color);
    if (hsl.lightness < 0.15) {
      return hsl.withLightness(0.18).toColor();
    }
    return color;
  }
}

class _HeadlightGlow extends StatelessWidget {
  final Color? color;
  const _HeadlightGlow({this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.centerLeft,
          radius: 1.5,
          colors: [
            Colors.yellow.withValues(alpha: 0.15),
            Colors.yellow.withValues(alpha: 0.05),
            Colors.transparent,
          ],
        ),
      ),
    );
  }
}
