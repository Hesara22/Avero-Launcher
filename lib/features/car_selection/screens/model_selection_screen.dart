import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/local/car_data.dart';
import '../../../data/models/car_brand.dart';
import '../../../data/models/car_model.dart';
import 'color_selection_screen.dart';

class ModelSelectionScreen extends StatelessWidget {
  final CarBrand brand;

  const ModelSelectionScreen({super.key, required this.brand});

  @override
  Widget build(BuildContext context) {
    final models = CarData.getModelsForBrand(brand.id);

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: Text(
          brand.name,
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
        child: ListView.separated(
          itemCount: models.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            return _ModelCard(
              model: models[index],
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ColorSelectionScreen(
                      brand: brand,
                      carModel: models[index],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _ModelCard extends StatelessWidget {
  final CarModel model;
  final VoidCallback onTap;

  const _ModelCard({required this.model, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.darkCard,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.darkBorder, width: 1),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.directions_car,
                color: AppColors.textSecondary,
                size: 32,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.displayName,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (model.yearRange.isNotEmpty)
                      Text(
                        model.yearRange,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
