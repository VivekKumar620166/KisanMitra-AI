import '../../domain/entities/soil_profile.dart';
import '../models/soil_profile_model.dart';

abstract class SoilProfileDataSource {
  SoilProfileModel readProfile(SoilType type);
  List<SoilType> knownTypes();
}

class StandardSoilProfileDataSource implements SoilProfileDataSource {
  const StandardSoilProfileDataSource();

  static const Map<SoilType, SoilProfileModel> _profiles = {
    SoilType.alluvial: SoilProfileModel(
      type: SoilType.alluvial,
      nitrogenFactor: 0.95,
      phosphorusFactor: 1.0,
      potashFactor: 1.0,
      typicalPh: 7.0,
    ),
    SoilType.black: SoilProfileModel(
      type: SoilType.black,
      nitrogenFactor: 1.0,
      phosphorusFactor: 1.15,
      potashFactor: 1.05,
      typicalPh: 7.8,
    ),
    SoilType.red: SoilProfileModel(
      type: SoilType.red,
      nitrogenFactor: 1.2,
      phosphorusFactor: 1.1,
      potashFactor: 1.2,
      typicalPh: 6.2,
    ),
    SoilType.loamy: SoilProfileModel(
      type: SoilType.loamy,
      nitrogenFactor: 0.9,
      phosphorusFactor: 0.9,
      potashFactor: 0.95,
      typicalPh: 6.8,
    ),
  };

  @override
  SoilProfileModel readProfile(SoilType type) => _profiles[type]!;

  @override
  List<SoilType> knownTypes() => _profiles.keys.toList(growable: false);
}
