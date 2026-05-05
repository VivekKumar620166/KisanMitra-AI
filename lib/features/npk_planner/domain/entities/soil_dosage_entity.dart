import 'package:equatable/equatable.dart';

import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import 'soil_profile.dart';

class SoilDosageEntity extends Equatable {
  final CropType crop;
  final SoilType soilType;
  final double acres;
  final double ureaKg;
  final double dapKg;
  final double mopKg;
  final double recommendedPh;

  const SoilDosageEntity({
    required this.crop,
    required this.soilType,
    required this.acres,
    required this.ureaKg,
    required this.dapKg,
    required this.mopKg,
    required this.recommendedPh,
  });

  double get totalFertilizerKg => ureaKg + dapKg + mopKg;

  @override
  List<Object?> get props =>
      [crop, soilType, acres, ureaKg, dapKg, mopKg, recommendedPh];
}
