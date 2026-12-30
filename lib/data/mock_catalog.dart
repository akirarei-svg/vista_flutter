import '../widgets/gear_artwork.dart';

enum GearCategory {
  semua('Semua'),
  kamera('Kamera'),
  lensa('Lensa'),
  lighting('Lighting'),
  audio('Audio'),
  drone('Drone');

  const GearCategory(this.label);
  final String label;
}

class GearItem {
  const GearItem({
    required this.id,
    required this.name,
    required this.storeName,
    required this.category,
    required this.mountTag,
    required this.rating,
    required this.priceShort,
    required this.priceUnit,
    required this.dailyPrice,
    required this.specs,
    required this.artwork,
  });

  final String id;
  final String name;
  final String storeName;
  final GearCategory category;
  final String mountTag;
  final String rating;
  final String priceShort;
  final String priceUnit;
  final int dailyPrice;
  final String specs;
  final GearArtworkType artwork;
}

class RentalStore {
  const RentalStore({
    required this.id,
    required this.name,
    required this.rating,
    required this.distanceLabel,
    required this.unitCount,
    required this.area,
    required this.artwork,
    this.verified = true,
  });

  final String id;
  final String name;
  final String rating;
  final String distanceLabel;
  final int unitCount;
  final String area;
  final StoreArtworkType artwork;
  final bool verified;
}

abstract final class VistaMockCatalog {
  static const List<String> locations = <String>[
    'Yogyakarta',
    'Jakarta Selatan',
    'Jakarta Pusat',
    'Bandung',
  ];

  static const List<GearItem> gears = <GearItem>[
    GearItem(
      id: 'sony-a7rv',
      name: 'Sony Alpha 7R V',
      storeName: 'KinoLens Studio',
      category: GearCategory.kamera,
      mountTag: 'E-Mount',
      rating: '4.9',
      priceShort: 'Rp 450rb',
      priceUnit: 'tarif /24j',
      dailyPrice: 450000,
      specs: '61MP Full-Frame · 8K 24p · 2x NP-FZ100 · Tas',
      artwork: GearArtworkType.mirrorlessCamera,
    ),
    GearItem(
      id: 'fe-24-70-gmii',
      name: 'FE 24-70mm GM II',
      storeName: 'IFRAME Jogja',
      category: GearCategory.lensa,
      mountTag: 'E-Mount',
      rating: '4.8',
      priceShort: 'Rp 240rb',
      priceUnit: 'tarif /24j',
      dailyPrice: 240000,
      specs: 'f/2.8 Constant · Nano AR II · Hood & Pouch',
      artwork: GearArtworkType.zoomLens,
    ),
    GearItem(
      id: 'amaran-200x',
      name: 'Amaran 200x S',
      storeName: 'KinoLens Studio',
      category: GearCategory.lighting,
      mountTag: 'Bowens',
      rating: '4.8',
      priceShort: 'Rp 180rb',
      priceUnit: 'tarif /24j',
      dailyPrice: 180000,
      specs: '200W Bi-Color 2700K–6500K · Light Stand + Softbox',
      artwork: GearArtworkType.cinemaLight,
    ),
    GearItem(
      id: 'rode-pro',
      name: 'Rode Wireless PRO',
      storeName: 'IFRAME Jogja',
      category: GearCategory.audio,
      mountTag: '32-bit',
      rating: '4.9',
      priceShort: 'Rp 140rb',
      priceUnit: 'tarif /24j',
      dailyPrice: 140000,
      specs: 'Dual TX + RX · 32-bit Float Internal · Charging Case',
      artwork: GearArtworkType.wirelessMic,
    ),
    GearItem(
      id: 'mavic-3-pro',
      name: 'Mavic 3 Pro',
      storeName: 'ApertureLab JKT',
      category: GearCategory.drone,
      mountTag: 'Triple Cam',
      rating: '4.9',
      priceShort: 'Rp 650rb',
      priceUnit: 'tarif /24j',
      dailyPrice: 650000,
      specs: 'Hasselblad 4/3 CMOS · 3x Baterai · RC Pro',
      artwork: GearArtworkType.drone,
    ),
  ];

  static const List<RentalStore> stores = <RentalStore>[
    RentalStore(
      id: 'kinolens',
      name: 'KinoLens Studio',
      rating: '4,9',
      distanceLabel: '1,2 km',
      unitCount: 42,
      area: 'Sleman',
      artwork: StoreArtworkType.kinoLens,
    ),
    RentalStore(
      id: 'iframe-jogja',
      name: 'IFRAME Jogja',
      rating: '4,8',
      distanceLabel: '2,4 km',
      unitCount: 28,
      area: 'Palagan',
      artwork: StoreArtworkType.apertureLab,
    ),
  ];
}
