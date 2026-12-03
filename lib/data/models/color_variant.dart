import 'package:flutter/material.dart';

class ColorVariant {
  final String id;
  final String carModelId;
  final String name;
  final String hexCode;
  final bool isDefault;

  const ColorVariant({
    required this.id,
    required this.carModelId,
    required this.name,
    required this.hexCode,
    this.isDefault = false,
  });

  Color get color {
    final hex = hexCode.replaceFirst('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  factory ColorVariant.fromJson(Map<String, dynamic> json) {
    return ColorVariant(
      id: json['id'] as String,
      carModelId: json['car_model_id'] as String,
      name: json['name'] as String,
      hexCode: json['hex_code'] as String,
      isDefault: json['is_default'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'car_model_id': carModelId,
        'name': name,
        'hex_code': hexCode,
        'is_default': isDefault,
      };
}
