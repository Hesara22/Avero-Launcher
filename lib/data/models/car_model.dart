class CarModel {
  final String id;
  final String brandId;
  final String name;
  final String? generation;
  final int? yearStart;
  final int? yearEnd;
  final String? variant;
  final int? imageWidth;
  final int? imageHeight;
  final String? baseImageUrl;
  final String? lightsImageUrl;
  final String? localBaseImage; // asset path for bundled images

  const CarModel({
    required this.id,
    required this.brandId,
    required this.name,
    this.generation,
    this.yearStart,
    this.yearEnd,
    this.variant,
    this.imageWidth,
    this.imageHeight,
    this.baseImageUrl,
    this.lightsImageUrl,
    this.localBaseImage,
  });

  String get displayName {
    final parts = <String>[name];
    if (generation != null) parts.add(generation!);
    if (variant != null) parts.add(variant!);
    return parts.join(' ');
  }

  String get yearRange {
    if (yearStart == null) return '';
    if (yearEnd == null) return '$yearStart–present';
    return '$yearStart–$yearEnd';
  }

  factory CarModel.fromJson(Map<String, dynamic> json) {
    return CarModel(
      id: json['id'] as String,
      brandId: json['brand_id'] as String,
      name: json['name'] as String,
      generation: json['generation'] as String?,
      yearStart: json['year_start'] as int?,
      yearEnd: json['year_end'] as int?,
      variant: json['variant'] as String?,
      imageWidth: json['image_width'] as int?,
      imageHeight: json['image_height'] as int?,
      baseImageUrl: json['base_image_url'] as String?,
      lightsImageUrl: json['lights_image_url'] as String?,
      localBaseImage: json['local_base_image'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'brand_id': brandId,
        'name': name,
        'generation': generation,
        'year_start': yearStart,
        'year_end': yearEnd,
        'variant': variant,
        'image_width': imageWidth,
        'image_height': imageHeight,
        'base_image_url': baseImageUrl,
        'lights_image_url': lightsImageUrl,
        'local_base_image': localBaseImage,
      };
}
