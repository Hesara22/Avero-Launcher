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
  ConsumerState<ColorSelectionScreen> createState() =>
      _ColorSelectionScreenState();
}

class _ColorSelectionScreenState extends ConsumerState<ColorSelectionScreen> {
  late List<ColorVariant> _colors;
  late ColorVariant _selectedColor;

  @override
  void initState() {
    super.initState();
    _colors = CarData.getColorsForModel(widget.carModel.id);
    _selectedColor =
        CarData.getDefaultColor(widget.carModel.id) ?? _colors.first;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: Text(
          '${widget.brand.name} ${widget.carModel.displayName}',
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppColors.darkSurface,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Car preview with selected color
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Car image placeholder with color tint
                    Container(
                      width: 400,
                      height: 200,
                      decoration: BoxDecoration(
                        color: _selectedColor.color.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _selectedColor.color.withValues(alpha: 0.3),
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.directions_car,
                          size: 120,
                          color: _selectedColor.color,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _selectedColor.name,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Color picker
            SizedBox(
              height: 80,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _colors.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final color = _colors[index];
                  final isSelected = color.id == _selectedColor.id;

                  return GestureDetector(
                    onTap: () => setState(() => _selectedColor = color),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: color.color,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.darkBorder,
                              width: isSelected ? 3 : 1,
                            ),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color:
                                          AppColors.primary.withValues(alpha: 0.4),
                                      blurRadius: 8,
                                      spreadRadius: 2,
                                    )
                                  ]
                                : null,
                          ),
                        ),
                        const SizedBox(height: 4),
                        SizedBox(
                          width: 60,
                          child: Text(
                            color.name,
                            style: TextStyle(
                              fontSize: 10,
                              color: isSelected
                                  ? AppColors.textPrimary
                                  : AppColors.textSecondary,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            // Confirm button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => _confirmSelection(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Select This Car',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmSelection() {
    ref
        .read(selectedCarProvider.notifier)
        .selectCar(widget.carModel, _selectedColor);

    // Pop back to dashboard
    Navigator.of(context).popUntil((route) => route.isFirst);
  }
}
