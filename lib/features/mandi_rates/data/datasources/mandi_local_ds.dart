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
    ),
    MandiRateModel(
      id: 'm2',
      mandiName: 'Karnal Grain Market',
      stateName: 'Haryana',
      crop: CropType.paddy,
      modalPricePerQuintal: 2410,
      mspPerQuintal: 2300,
      arrivalsTonnes: 315,
    ),
    MandiRateModel(
      id: 'm3',
      mandiName: 'Bathinda Cotton Yard',
      stateName: 'Punjab',
      crop: CropType.cotton,
      modalPricePerQuintal: 7050,
      mspPerQuintal: 7121,
      arrivalsTonnes: 145,
    ),
    MandiRateModel(
      id: 'm4',
      mandiName: 'Kota Krishi Upaj Mandi',
      stateName: 'Rajasthan',
      crop: CropType.maize,
      modalPricePerQuintal: 2290,
      mspPerQuintal: 2225,
      arrivalsTonnes: 260,
    ),
    MandiRateModel(
      id: 'm5',
      mandiName: 'Indore Chhavni Mandi',
      stateName: 'Madhya Pradesh',
      crop: CropType.wheat,
      modalPricePerQuintal: 2450,
      mspPerQuintal: 2275,
      arrivalsTonnes: 390,
    ),
    MandiRateModel(
      id: 'm6',
      mandiName: 'Alwar Grain Yard',
      stateName: 'Rajasthan',
      crop: CropType.maize,
      modalPricePerQuintal: 2180,
      mspPerQuintal: 2225,
      arrivalsTonnes: 190,
    ),
  ];

  @override
  Future<List<MandiRateModel>> readRates() async => _seeded;

  @override
  List<String> availableStates() =>
      _seeded.map((e) => e.stateName).toSet().toList()..sort();
}
