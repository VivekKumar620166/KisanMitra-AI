import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../models/mandi_rate_model.dart';

abstract class MandiLocalDataSource {
  Future<List<MandiRateModel>> readRates();
  List<String> availableStates();
}

class SeededMandiLocalDataSource implements MandiLocalDataSource {
  static const List<MandiRateModel> _seeded = [
    MandiRateModel(
      id: 'm1',
      mandiName: 'Khanna APMC',
      stateName: 'Punjab',
      crop: CropType.wheat,
      modalPricePerQuintal: 2380,
      mspPerQuintal: 2275,
      arrivalsTonnes: 420,
      latitude: 30.7046,
      longitude: 76.2218,
    ),
    MandiRateModel(
      id: 'm2',
      mandiName: 'Karnal Grain Market',
      stateName: 'Haryana',
      crop: CropType.paddy,
      modalPricePerQuintal: 2410,
      mspPerQuintal: 2300,
      arrivalsTonnes: 315,
      latitude: 29.6857,
      longitude: 76.9905,
    ),
    MandiRateModel(
      id: 'm3',
      mandiName: 'Bathinda Cotton Yard',
      stateName: 'Punjab',
      crop: CropType.cotton,
      modalPricePerQuintal: 7050,
      mspPerQuintal: 7121,
      arrivalsTonnes: 145,
      latitude: 30.2110,
      longitude: 74.9455,
    ),
    MandiRateModel(
      id: 'm4',
      mandiName: 'Kota Krishi Upaj Mandi',
      stateName: 'Rajasthan',
      crop: CropType.maize,
      modalPricePerQuintal: 2290,
      mspPerQuintal: 2225,
      arrivalsTonnes: 260,
      latitude: 25.2138,
      longitude: 75.8648,
    ),
    MandiRateModel(
      id: 'm5',
      mandiName: 'Indore Chhavni Mandi',
      stateName: 'Madhya Pradesh',
      crop: CropType.wheat,
      modalPricePerQuintal: 2450,
      mspPerQuintal: 2275,
      arrivalsTonnes: 390,
      latitude: 22.7196,
      longitude: 75.8577,
    ),
    MandiRateModel(
      id: 'm6',
      mandiName: 'Alwar Grain Yard',
      stateName: 'Rajasthan',
      crop: CropType.maize,
      modalPricePerQuintal: 2180,
      mspPerQuintal: 2225,
      arrivalsTonnes: 190,
      latitude: 27.5530,
      longitude: 76.6346,
    ),
  ];

  @override
  Future<List<MandiRateModel>> readRates() async => _seeded;

  @override
  List<String> availableStates() =>
      _seeded.map((e) => e.stateName).toSet().toList()..sort();
}
