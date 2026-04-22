import 'package:equatable/equatable.dart';
import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';

class NpkRecommendationEntity extends Equatable {
  final CropType crop;
  final double acres;
  final double soilPh;
  final double ureaKg;
  final double dapKg;
  final double mopKg;
  final double basalUreaKg;
  final double topDressUreaKg;
  final double limeKg;
  final double gypsumKg;

  const NpkRecommendationEntity({
    required this.crop,
    required this.acres,
    this.soilPh = 7.0,
    required this.ureaKg,
    required this.dapKg,
    required this.mopKg,
    this.basalUreaKg = 0,
    this.topDressUreaKg = 0,
    this.limeKg = 0,
    this.gypsumKg = 0,
  });

  @override
  List<Object?> get props => [
        crop,
        acres,
        soilPh,
        ureaKg,
        dapKg,
        mopKg,
        basalUreaKg,
        topDressUreaKg,
        limeKg,
        gypsumKg,
      ];
}
