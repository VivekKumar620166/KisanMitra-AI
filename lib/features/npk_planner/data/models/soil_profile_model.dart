import '../../domain/entities/soil_profile.dart';

class SoilProfileModel {
  final SoilType type;
  final double nitrogenFactor;
  final double phosphorusFactor;
  final double potashFactor;
  final double typicalPh;

  const SoilProfileModel({
    required this.type,
    required this.nitrogenFactor,
    required this.phosphorusFactor,
    required this.potashFactor,
    required this.typicalPh,
  });

  SoilProfile toEntity() => SoilProfile(
        type: type,
        nitrogenFactor: nitrogenFactor,
        phosphorusFactor: phosphorusFactor,
        potashFactor: potashFactor,
        typicalPh: typicalPh,
      );
}
