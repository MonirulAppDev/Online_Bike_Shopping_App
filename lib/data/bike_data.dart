import '../models/bike_model.dart';

class BikeData {
  BikeData._();

  static const List<BikeModel> bikes = [
    BikeModel(
      id: '1',
      name: 'PEUGEOT - LR01',
      brand: 'PEUGEOT',
      type: 'road',
      price: 1999.99,
      imageAsset: 'assets/images/bike1.png',
      isOnSale: false,
      isFeatured: true,
      description:
          'The LR01 uses the same design as the most iconic bikes from PEUGEOT® Cycles 130-year history and combines it with agile, dynamic performance that\'s perfectly suited to navigating today\'s cities. As well as a lugged steel frame and iconic PEUGEOT black-and-white chequer design, this city bike also features a 16-speed Shimano Claris drivetrain.',
      specifications: {
        'Frame': 'Lugged Steel',
        'Fork': 'Carbon Fiber',
        'Drivetrain': 'Shimano Claris 16-speed',
        'Brakes': 'Dual Pivot Caliper',
        'Wheels': '700c Alloy',
        'Weight': '9.5 kg',
      },
    ),
    BikeModel(
      id: '2',
      name: 'PILOT - CHROMOLY 520',
      brand: 'PILOT',
      type: 'road',
      price: 1999.99,
      imageAsset: 'assets/images/bike2.png',
      isOnSale: false,
      isFeatured: false,
      description:
          'Built with double-butted 4130 chromoly tubing, the Pilot 520 is a go-anywhere touring machine with relaxed geometry and wide tire clearance.',
      specifications: {
        'Frame': 'Chromoly 4130 Steel',
        'Fork': 'Chromoly Steel',
        'Drivetrain': 'Shimano Sora 18-speed',
        'Brakes': 'Tektro V-Brake',
        'Wheels': '700c Double-wall',
        'Weight': '10.2 kg',
      },
    ),
    BikeModel(
      id: '3',
      name: 'SMITH - Trade',
      brand: 'SMITH',
      type: 'helmet',
      price: 120.00,
      imageAsset: 'assets/images/helmet1.png',
      isOnSale: true,
      salePercent: 30,
      isFeatured: false,
      description:
          'The Smith Trade helmet is a lightweight, ventilated road helmet designed for performance-oriented cyclists who want style and safety.',
      specifications: {
        'Material': 'In-Mold Polycarbonate',
        'Ventilation': '21 Air Channels',
        'Fit System': 'BOA Fit System',
        'Certification': 'CPSC, CE EN1078',
        'Weight': '265g',
        'Sizes': 'S, M, L',
      },
    ),
    BikeModel(
      id: '4',
      name: 'TREK - FX 3',
      brand: 'TREK',
      type: 'road',
      price: 849.99,
      imageAsset: 'assets/images/bike3.png',
      isOnSale: true,
      salePercent: 30,
      isFeatured: true,
      description:
          'Trek FX 3 is a versatile fitness bike with alloy frame and carbon fork, perfect for commuting and weekend rides with 24-speed Shimano drivetrain.',
      specifications: {
        'Frame': 'Alpha Silver Aluminum',
        'Fork': 'Full Carbon Fiber',
        'Drivetrain': 'Shimano 24-speed',
        'Brakes': 'Bontrager Elite Aero',
        'Wheels': '700c Bontrager',
        'Weight': '8.9 kg',
      },
    ),
    BikeModel(
      id: '5',
      name: 'GIRO - Syntax',
      brand: 'GIRO',
      type: 'helmet',
      price: 185.00,
      imageAsset: 'assets/images/helmet2.png',
      isOnSale: false,
      isFeatured: false,
      description:
          'The Giro Syntax MIPS road helmet combines lightweight construction with premium MIPS protection for the safest riding experience.',
      specifications: {
        'Material': 'Polycarbonate Shell',
        'Ventilation': '25 Vents',
        'Fit System': 'Roc Loc 5',
        'Certification': 'CPSC, CE',
        'Weight': '240g',
        'Sizes': 'S, M, L, XL',
      },
    ),
    BikeModel(
      id: '6',
      name: 'SPECIALIZED - Allez',
      brand: 'SPECIALIZED',
      type: 'road',
      price: 1299.99,
      imageAsset: 'assets/images/bike4.png',
      isOnSale: false,
      isFeatured: false,
      description:
          'The Specialized Allez is the gold standard for entry-level road bikes, featuring E5 aluminum frame with geometry inspired from professional race bikes.',
      specifications: {
        'Frame': 'E5 Premium Aluminum',
        'Fork': 'Full Carbon',
        'Drivetrain': 'Shimano Claris 16-speed',
        'Brakes': 'Tektro R315',
        'Wheels': '700c Axis Elite',
        'Weight': '8.7 kg',
      },
    ),
  ];

  static const List<String> categories = ['All', 'road', 'mountain', 'helmet'];

  static const Map<String, String> categoryIcons = {
    'All': '',
    'road': 'bike',
    'mountain': 'mountain',
    'helmet': 'helmet',
  };
}
