class CarBrand {
  final String id;
  final String name;
  final String? logoUrl;
  final int sortOrder;

  const CarBrand({
    required this.id,
    required this.name,
    this.logoUrl,
    this.sortOrder = 0,
  });

  factory CarBrand.fromJson(Map<String, dynamic> json) {
    return CarBrand(
      id: json['id'] as String,
      name: json['name'] as String,
      logoUrl: json['logo_url'] as String?,
      sortOrder: json['sort_order'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'logo_url': logoUrl,
        'sort_order': sortOrder,
      };
}
