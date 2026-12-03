import '../models/car_brand.dart';
import '../models/car_model.dart';
import '../models/color_variant.dart';

/// Hardcoded car data for MVP. Will be migrated to Supabase later.
class CarData {
  CarData._();

  static const List<CarBrand> brands = [
    CarBrand(id: 'toyota', name: 'Toyota', sortOrder: 1),
    CarBrand(id: 'suzuki', name: 'Suzuki', sortOrder: 2),
    CarBrand(id: 'honda', name: 'Honda', sortOrder: 3),
    CarBrand(id: 'nissan', name: 'Nissan', sortOrder: 4),
    CarBrand(id: 'mitsubishi', name: 'Mitsubishi', sortOrder: 5),
    CarBrand(id: 'perodua', name: 'Perodua', sortOrder: 6),
    CarBrand(id: 'micro', name: 'Micro', sortOrder: 7),
  ];

  static const List<CarModel> models = [
    // Toyota
    CarModel(
      id: 'toyota-aqua-nhp10',
      brandId: 'toyota',
      name: 'Aqua',
      generation: 'NHP10',
      yearStart: 2011,
      yearEnd: 2017,
      localBaseImage: 'assets/cars/base/toyota_aqua_nhp10.png',
    ),
    CarModel(
      id: 'toyota-prius-xw30',
      brandId: 'toyota',
      name: 'Prius',
      generation: 'XW30',
      yearStart: 2009,
      yearEnd: 2015,
      localBaseImage: 'assets/cars/base/toyota_prius_xw30.png',
    ),
    CarModel(
      id: 'toyota-vitz-xp130',
      brandId: 'toyota',
      name: 'Vitz',
      generation: 'XP130',
      yearStart: 2010,
      yearEnd: 2019,
      localBaseImage: 'assets/cars/base/toyota_vitz_xp130.png',
    ),
    CarModel(
      id: 'toyota-corolla-axio-nke165',
      brandId: 'toyota',
      name: 'Corolla Axio',
      generation: 'NKE165',
      yearStart: 2012,
      yearEnd: 2021,
      localBaseImage: 'assets/cars/base/toyota_corolla_axio_nke165.png',
    ),

    // Suzuki
    CarModel(
      id: 'suzuki-wagonr-mh55s',
      brandId: 'suzuki',
      name: 'WagonR',
      generation: 'MH55S',
      yearStart: 2017,
      yearEnd: 2024,
      localBaseImage: 'assets/cars/base/suzuki_wagonr_mh55s.png',
    ),
    CarModel(
      id: 'suzuki-alto-ha36s',
      brandId: 'suzuki',
      name: 'Alto',
      generation: 'HA36S',
      yearStart: 2014,
      yearEnd: 2021,
      localBaseImage: 'assets/cars/base/suzuki_alto_ha36s.png',
    ),
    CarModel(
      id: 'suzuki-swift-zc33s',
      brandId: 'suzuki',
      name: 'Swift',
      generation: 'ZC33S',
      yearStart: 2017,
      yearEnd: 2023,
      localBaseImage: 'assets/cars/base/suzuki_swift_zc33s.png',
    ),

    // Honda
    CarModel(
      id: 'honda-fit-gk',
      brandId: 'honda',
      name: 'Fit',
      generation: 'GK',
      yearStart: 2013,
      yearEnd: 2020,
      localBaseImage: 'assets/cars/base/honda_fit_gk.png',
    ),
    CarModel(
      id: 'honda-vezel-ru',
      brandId: 'honda',
      name: 'Vezel',
      generation: 'RU',
      yearStart: 2013,
      yearEnd: 2021,
      localBaseImage: 'assets/cars/base/honda_vezel_ru.png',
    ),
    CarModel(
      id: 'honda-grace-gm',
      brandId: 'honda',
      name: 'Grace',
      generation: 'GM',
      yearStart: 2014,
      yearEnd: 2020,
      localBaseImage: 'assets/cars/base/honda_grace_gm.png',
    ),

    // Nissan
    CarModel(
      id: 'nissan-xtrail-t30-facelift',
      brandId: 'nissan',
      name: 'X-Trail',
      generation: 'T30',
      yearStart: 2003,
      yearEnd: 2007,
      variant: 'Facelift',
      localBaseImage: 'assets/cars/base/nissan_xtrail_t30_facelift.png',
    ),
    CarModel(
      id: 'nissan-march-k13',
      brandId: 'nissan',
      name: 'March',
      generation: 'K13',
      yearStart: 2010,
      yearEnd: 2017,
      localBaseImage: 'assets/cars/base/nissan_march_k13.png',
    ),

    // Perodua
    CarModel(
      id: 'perodua-axia',
      brandId: 'perodua',
      name: 'Axia',
      yearStart: 2014,
      yearEnd: 2023,
      localBaseImage: 'assets/cars/base/perodua_axia.png',
    ),

    // Mitsubishi
    CarModel(
      id: 'mitsubishi-lancer-cs',
      brandId: 'mitsubishi',
      name: 'Lancer',
      generation: 'CS',
      yearStart: 2000,
      yearEnd: 2007,
      localBaseImage: 'assets/cars/base/mitsubishi_lancer_cs.png',
    ),

    // Micro
    CarModel(
      id: 'micro-panda',
      brandId: 'micro',
      name: 'Panda',
      yearStart: 2012,
      yearEnd: 2018,
      localBaseImage: 'assets/cars/base/micro_panda.png',
    ),
  ];

  /// Color variants for each car model.
  /// Using common factory colors for Sri Lankan market vehicles.
  static const List<ColorVariant> colorVariants = [
    // Toyota Aqua
    ColorVariant(id: 'aqua-white', carModelId: 'toyota-aqua-nhp10', name: 'Super White', hexCode: '#F0F0F0', isDefault: true),
    ColorVariant(id: 'aqua-silver', carModelId: 'toyota-aqua-nhp10', name: 'Silver Metallic', hexCode: '#C0C0C0'),
    ColorVariant(id: 'aqua-black', carModelId: 'toyota-aqua-nhp10', name: 'Black Mica', hexCode: '#1A1A1A'),
    ColorVariant(id: 'aqua-blue', carModelId: 'toyota-aqua-nhp10', name: 'Blue Metallic', hexCode: '#1E5B94'),
    ColorVariant(id: 'aqua-red', carModelId: 'toyota-aqua-nhp10', name: 'Red Mica', hexCode: '#8B1A1A'),
    ColorVariant(id: 'aqua-pearl', carModelId: 'toyota-aqua-nhp10', name: 'Pearl White', hexCode: '#FAFAFA'),

    // Toyota Prius
    ColorVariant(id: 'prius-white', carModelId: 'toyota-prius-xw30', name: 'Super White', hexCode: '#F0F0F0', isDefault: true),
    ColorVariant(id: 'prius-silver', carModelId: 'toyota-prius-xw30', name: 'Classic Silver', hexCode: '#B8B8B8'),
    ColorVariant(id: 'prius-black', carModelId: 'toyota-prius-xw30', name: 'Black', hexCode: '#1A1A1A'),
    ColorVariant(id: 'prius-blue', carModelId: 'toyota-prius-xw30', name: 'Blue Ribbon', hexCode: '#2B4F8C'),
    ColorVariant(id: 'prius-grey', carModelId: 'toyota-prius-xw30', name: 'Grey Metallic', hexCode: '#6B6B6B'),
    ColorVariant(id: 'prius-red', carModelId: 'toyota-prius-xw30', name: 'Barcelona Red', hexCode: '#7A1F1F'),

    // Toyota Vitz
    ColorVariant(id: 'vitz-white', carModelId: 'toyota-vitz-xp130', name: 'White', hexCode: '#F0F0F0', isDefault: true),
    ColorVariant(id: 'vitz-silver', carModelId: 'toyota-vitz-xp130', name: 'Silver', hexCode: '#C0C0C0'),
    ColorVariant(id: 'vitz-black', carModelId: 'toyota-vitz-xp130', name: 'Black', hexCode: '#1A1A1A'),
    ColorVariant(id: 'vitz-orange', carModelId: 'toyota-vitz-xp130', name: 'Orange Metallic', hexCode: '#D4652F'),
    ColorVariant(id: 'vitz-blue', carModelId: 'toyota-vitz-xp130', name: 'Blue', hexCode: '#2E5FA1'),
    ColorVariant(id: 'vitz-red', carModelId: 'toyota-vitz-xp130', name: 'Red', hexCode: '#B22222'),

    // Toyota Corolla Axio
    ColorVariant(id: 'axio-white', carModelId: 'toyota-corolla-axio-nke165', name: 'Super White', hexCode: '#F0F0F0', isDefault: true),
    ColorVariant(id: 'axio-silver', carModelId: 'toyota-corolla-axio-nke165', name: 'Silver Metallic', hexCode: '#B8B8B8'),
    ColorVariant(id: 'axio-black', carModelId: 'toyota-corolla-axio-nke165', name: 'Black Mica', hexCode: '#1A1A1A'),
    ColorVariant(id: 'axio-grey', carModelId: 'toyota-corolla-axio-nke165', name: 'Grey Metallic', hexCode: '#707070'),
    ColorVariant(id: 'axio-blue', carModelId: 'toyota-corolla-axio-nke165', name: 'Dark Blue', hexCode: '#1C3A6E'),

    // Suzuki WagonR
    ColorVariant(id: 'wagonr-white', carModelId: 'suzuki-wagonr-mh55s', name: 'Pure White', hexCode: '#F5F5F5', isDefault: true),
    ColorVariant(id: 'wagonr-silver', carModelId: 'suzuki-wagonr-mh55s', name: 'Silky Silver', hexCode: '#C8C8C8'),
    ColorVariant(id: 'wagonr-black', carModelId: 'suzuki-wagonr-mh55s', name: 'Bluish Black', hexCode: '#1E1E2E'),
    ColorVariant(id: 'wagonr-beige', carModelId: 'suzuki-wagonr-mh55s', name: 'Beige', hexCode: '#C8B88A'),
    ColorVariant(id: 'wagonr-blue', carModelId: 'suzuki-wagonr-mh55s', name: 'Cerulean Blue', hexCode: '#3B6BA5'),
    ColorVariant(id: 'wagonr-pink', carModelId: 'suzuki-wagonr-mh55s', name: 'Pink', hexCode: '#E8A0BF'),

    // Suzuki Alto
    ColorVariant(id: 'alto-white', carModelId: 'suzuki-alto-ha36s', name: 'Superior White', hexCode: '#F5F5F5', isDefault: true),
    ColorVariant(id: 'alto-silver', carModelId: 'suzuki-alto-ha36s', name: 'Silky Silver', hexCode: '#C0C0C0'),
    ColorVariant(id: 'alto-black', carModelId: 'suzuki-alto-ha36s', name: 'Bluish Black', hexCode: '#1E1E2E'),
    ColorVariant(id: 'alto-blue', carModelId: 'suzuki-alto-ha36s', name: 'Cerulean Blue', hexCode: '#3B6BA5'),
    ColorVariant(id: 'alto-brown', carModelId: 'suzuki-alto-ha36s', name: 'Brown', hexCode: '#7B5B3A'),

    // Suzuki Swift
    ColorVariant(id: 'swift-white', carModelId: 'suzuki-swift-zc33s', name: 'Pure White Pearl', hexCode: '#FAFAFA', isDefault: true),
    ColorVariant(id: 'swift-silver', carModelId: 'suzuki-swift-zc33s', name: 'Premium Silver', hexCode: '#B8B8B8'),
    ColorVariant(id: 'swift-black', carModelId: 'suzuki-swift-zc33s', name: 'Super Black Pearl', hexCode: '#0D0D0D'),
    ColorVariant(id: 'swift-red', carModelId: 'suzuki-swift-zc33s', name: 'Burning Red Pearl', hexCode: '#B22222'),
    ColorVariant(id: 'swift-blue', carModelId: 'suzuki-swift-zc33s', name: 'Speed Blue', hexCode: '#1A4B8C'),
    ColorVariant(id: 'swift-yellow', carModelId: 'suzuki-swift-zc33s', name: 'Champion Yellow', hexCode: '#F5C71A'),

    // Honda Fit
    ColorVariant(id: 'fit-white', carModelId: 'honda-fit-gk', name: 'White Orchid Pearl', hexCode: '#F0EDE8', isDefault: true),
    ColorVariant(id: 'fit-silver', carModelId: 'honda-fit-gk', name: 'Lunar Silver', hexCode: '#B0B0B0'),
    ColorVariant(id: 'fit-black', carModelId: 'honda-fit-gk', name: 'Crystal Black Pearl', hexCode: '#1A1A1A'),
    ColorVariant(id: 'fit-blue', carModelId: 'honda-fit-gk', name: 'Aegean Blue', hexCode: '#1E4D8C'),
    ColorVariant(id: 'fit-red', carModelId: 'honda-fit-gk', name: 'Milano Red', hexCode: '#CC2222'),
    ColorVariant(id: 'fit-orange', carModelId: 'honda-fit-gk', name: 'Sunset Orange', hexCode: '#E05A20'),

    // Honda Vezel
    ColorVariant(id: 'vezel-white', carModelId: 'honda-vezel-ru', name: 'White Orchid Pearl', hexCode: '#F0EDE8', isDefault: true),
    ColorVariant(id: 'vezel-silver', carModelId: 'honda-vezel-ru', name: 'Lunar Silver', hexCode: '#B0B0B0'),
    ColorVariant(id: 'vezel-black', carModelId: 'honda-vezel-ru', name: 'Crystal Black Pearl', hexCode: '#1A1A1A'),
    ColorVariant(id: 'vezel-blue', carModelId: 'honda-vezel-ru', name: 'Morpho Blue', hexCode: '#1A3D7A'),
    ColorVariant(id: 'vezel-red', carModelId: 'honda-vezel-ru', name: 'Passion Red Pearl', hexCode: '#9B1B30'),
    ColorVariant(id: 'vezel-grey', carModelId: 'honda-vezel-ru', name: 'Modern Steel', hexCode: '#6B6B6B'),

    // Honda Grace
    ColorVariant(id: 'grace-white', carModelId: 'honda-grace-gm', name: 'White Orchid Pearl', hexCode: '#F0EDE8', isDefault: true),
    ColorVariant(id: 'grace-silver', carModelId: 'honda-grace-gm', name: 'Lunar Silver', hexCode: '#B0B0B0'),
    ColorVariant(id: 'grace-black', carModelId: 'honda-grace-gm', name: 'Crystal Black Pearl', hexCode: '#1A1A1A'),
    ColorVariant(id: 'grace-grey', carModelId: 'honda-grace-gm', name: 'Modern Steel', hexCode: '#6B6B6B'),
    ColorVariant(id: 'grace-blue', carModelId: 'honda-grace-gm', name: 'Brilliant Sporty Blue', hexCode: '#2050A0'),

    // Nissan X-Trail T30
    ColorVariant(id: 'xtrail-white', carModelId: 'nissan-xtrail-t30-facelift', name: 'Alpine White', hexCode: '#F0F0F0', isDefault: true),
    ColorVariant(id: 'xtrail-silver', carModelId: 'nissan-xtrail-t30-facelift', name: 'Blade Silver', hexCode: '#A8A8A8'),
    ColorVariant(id: 'xtrail-black', carModelId: 'nissan-xtrail-t30-facelift', name: 'Black', hexCode: '#1A1A1A'),
    ColorVariant(id: 'xtrail-grey', carModelId: 'nissan-xtrail-t30-facelift', name: 'Platinum Grey', hexCode: '#808080'),
    ColorVariant(id: 'xtrail-blue', carModelId: 'nissan-xtrail-t30-facelift', name: 'Twilight Blue', hexCode: '#2C4A7C'),
    ColorVariant(id: 'xtrail-green', carModelId: 'nissan-xtrail-t30-facelift', name: 'Sherwood Green', hexCode: '#2D5A3D'),
    ColorVariant(id: 'xtrail-red', carModelId: 'nissan-xtrail-t30-facelift', name: 'Sunset Red', hexCode: '#8B2500'),

    // Nissan March
    ColorVariant(id: 'march-white', carModelId: 'nissan-march-k13', name: 'White', hexCode: '#F5F5F5', isDefault: true),
    ColorVariant(id: 'march-silver', carModelId: 'nissan-march-k13', name: 'Brilliant Silver', hexCode: '#C0C0C0'),
    ColorVariant(id: 'march-black', carModelId: 'nissan-march-k13', name: 'Black', hexCode: '#1A1A1A'),
    ColorVariant(id: 'march-red', carModelId: 'nissan-march-k13', name: 'Radiant Red', hexCode: '#CC2222'),
    ColorVariant(id: 'march-blue', carModelId: 'nissan-march-k13', name: 'Sapphire Blue', hexCode: '#1C3D6E'),

    // Perodua Axia
    ColorVariant(id: 'axia-white', carModelId: 'perodua-axia', name: 'Ivory White', hexCode: '#FAFAF0', isDefault: true),
    ColorVariant(id: 'axia-silver', carModelId: 'perodua-axia', name: 'Glittering Silver', hexCode: '#C0C0C0'),
    ColorVariant(id: 'axia-black', carModelId: 'perodua-axia', name: 'Ebony Black', hexCode: '#1A1A1A'),
    ColorVariant(id: 'axia-red', carModelId: 'perodua-axia', name: 'Lava Red', hexCode: '#B22222'),
    ColorVariant(id: 'axia-blue', carModelId: 'perodua-axia', name: 'Electric Blue', hexCode: '#2060B0'),

    // Mitsubishi Lancer
    ColorVariant(id: 'lancer-white', carModelId: 'mitsubishi-lancer-cs', name: 'White Solid', hexCode: '#F0F0F0', isDefault: true),
    ColorVariant(id: 'lancer-silver', carModelId: 'mitsubishi-lancer-cs', name: 'Cool Silver', hexCode: '#B8B8B8'),
    ColorVariant(id: 'lancer-black', carModelId: 'mitsubishi-lancer-cs', name: 'Mystic Black', hexCode: '#1A1A1A'),
    ColorVariant(id: 'lancer-blue', carModelId: 'mitsubishi-lancer-cs', name: 'Ocean Blue', hexCode: '#1E4B8C'),
    ColorVariant(id: 'lancer-red', carModelId: 'mitsubishi-lancer-cs', name: 'Rally Red', hexCode: '#CC2222'),
    ColorVariant(id: 'lancer-grey', carModelId: 'mitsubishi-lancer-cs', name: 'Gunmetal Grey', hexCode: '#505050'),

    // Micro Panda
    ColorVariant(id: 'panda-white', carModelId: 'micro-panda', name: 'White', hexCode: '#F5F5F5', isDefault: true),
    ColorVariant(id: 'panda-silver', carModelId: 'micro-panda', name: 'Silver', hexCode: '#C0C0C0'),
    ColorVariant(id: 'panda-black', carModelId: 'micro-panda', name: 'Black', hexCode: '#1A1A1A'),
    ColorVariant(id: 'panda-red', carModelId: 'micro-panda', name: 'Red', hexCode: '#CC2222'),
    ColorVariant(id: 'panda-blue', carModelId: 'micro-panda', name: 'Blue', hexCode: '#2060B0'),
  ];

  static List<CarModel> getModelsForBrand(String brandId) {
    return models.where((m) => m.brandId == brandId).toList();
  }

  static List<ColorVariant> getColorsForModel(String carModelId) {
    return colorVariants.where((c) => c.carModelId == carModelId).toList();
  }

  static CarBrand? getBrand(String brandId) {
    try {
      return brands.firstWhere((b) => b.id == brandId);
    } catch (_) {
      return null;
    }
  }

  static CarModel? getModel(String modelId) {
    try {
      return models.firstWhere((m) => m.id == modelId);
    } catch (_) {
      return null;
    }
  }

  static ColorVariant? getDefaultColor(String carModelId) {
    final colors = getColorsForModel(carModelId);
    try {
      return colors.firstWhere((c) => c.isDefault);
    } catch (_) {
      return colors.isNotEmpty ? colors.first : null;
    }
  }
}
