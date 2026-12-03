import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/local/car_data.dart';
import '../../../data/models/car_brand.dart';
import '../../../data/models/car_model.dart';
import '../../../data/models/color_variant.dart';
import '../../launcher/providers/app_providers.dart';

class ColorSelectionScreen extends ConsumerStatefulWidget {
  final CarBrand brand;
  final CarModel carModel;

  const ColorSelectionScreen({
    super.key,
    required this.brand,
    required this.carModel,
  });

  @override
  ConsumerState<ColorSelectionScreen> createState() => _ColorSelectionScreenState();
}

class _ColorSelectionScreenState extends ConsumerState<ColorSelectionScreen> {
  late List<ColorVariant> _colors;
  late ColorVariant _selectedColor;

  @override
  void initState() {
    super.initState();
    _colors = CarData.getColorsForModel(widget.carModel.id);
    _selectedColor = CarData.getDefaultColor(widget.carModel.id) ?? _colors.first;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: Text(
          '${widget.brand.name} ${widget.carModel.displayName}',
          style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.darkSurface,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Car preview with color
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Car image with color tint
                    SizedBox(
                      height: 200,
                      child: widget.carModel.localBaseImage != null
                          ? ColorFiltered(
                              colorFilter: ColorFilter.mode(
                                _adjustColor(_selectedColor.color),
                                BlendMode.modulate,
                              ),
                              child: Image.asset(
                                widget.carModel.localBaseImage!,
                                fit: BoxFit.contain,
                                errorBuilder: (_, _, _) => _buildPlaceholder(),
                              ),
                            )
                          : _buildPlaceholder(),
                    ),
                    const SizedBox(height: 12),
                    // Color name
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: Text(
                        _selectedColor.name,
                        key: ValueKey(_selectedColor.id),
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Text(
                      widget.carModel.yearRange,
                      style: TextStyle(
                        color: AppColors.textSecondary.withValues(alpha: 0.5),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Color picker
            SizedBox(
              height: 72,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _colors.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final color = _colors[index];
                  final isSelected = color.id == _selectedColor.id;

                  return GestureDetector(
                    onTap: () => setState(() => _selectedColor = color),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: isSelected ? 50 : 44,
                            height: isSelected ? 50 : 44,
                            decoration: BoxDecoration(
                              color: color.color,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected ? AppColors.primary : AppColors.darkBorder,
                                width: isSelected ? 3 : 1,
                              ),
                              boxShadow: isSelected
                                  ? [BoxShadow(
                                      color: AppColors.primary.withValues(alpha: 0.4),
                                      blurRadius: 10,
                                      spreadRadius: 1,
                                    )]
                                  : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            // Confirm button
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _confirmSelection,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text(
                  'Select This Car',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Icon(Icons.directions_car_rounded, size: 100, color: _selectedColor.color);
  }

  Color _adjustColor(Color color) {
    final hsl = HSLColor.fromColor(color);
    if (hsl.lightness < 0.15) return hsl.withLightness(0.18).toColor();
    return color;
  }

  void _confirmSelection() {
    ref.read(selectedCarProvider.notifier).selectCar(widget.carModel, _selectedColor);
    Navigator.of(context).popUntil((route) => route.isFirst);
  }
}
