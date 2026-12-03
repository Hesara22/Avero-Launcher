import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/local/car_data.dart';
import '../../../data/models/car_brand.dart';
import 'model_selection_screen.dart';

class BrandSelectionScreen extends StatelessWidget {
  const BrandSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final brands = CarData.brands;

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text(
          'Select Brand',
          style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.darkSurface,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 1.5,
          ),
          itemCount: brands.length,
          itemBuilder: (context, index) {
            return _BrandCard(
              brand: brands[index],
              modelCount: CarData.getModelsForBrand(brands[index].id).length,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ModelSelectionScreen(brand: brands[index]),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _BrandCard extends StatefulWidget {
  final CarBrand brand;
  final int modelCount;
  final VoidCallback onTap;

  const _BrandCard({required this.brand, required this.modelCount, required this.onTap});

  @override
  State<_BrandCard> createState() => _BrandCardState();
}

class _BrandCardState extends State<_BrandCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _pressed
              ? AppColors.primary.withValues(alpha: 0.1)
              : AppColors.darkCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _pressed ? AppColors.primary.withValues(alpha: 0.4) : AppColors.darkBorder,
            width: _pressed ? 1.5 : 0.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.brand.name,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              '${widget.modelCount} model${widget.modelCount != 1 ? 's' : ''}',
              style: TextStyle(
                color: AppColors.textSecondary.withValues(alpha: 0.5),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
