import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../entities/soil_dosage_entity.dart';
import '../entities/soil_profile.dart';
import '../repositories/npk_planner_repository.dart';

class DosageInputException implements Exception {
  final String message;

  const DosageInputException(this.message);

  @override
  String toString() => 'DosageInputException: $message';
}

class CalculateSoilDosageUseCase {
  final NpkPlannerRepository _repository;

  const CalculateSoilDosageUseCase(this._repository);

  SoilDosageEntity call({
    required CropType crop,
    required SoilType soilType,
    required double acres,
  }) {
    if (!acres.isFinite || acres <= 0) {
      throw const DosageInputException('Acreage must be a positive number');
    }
    if (acres > 500) {
      throw const DosageInputException('Acreage above 500 ac needs agronomist review');
    }

    final profile = _repository.getSoilProfile(soilType);
    final (n, p, k) = _repository.getCropAcreTargets(crop);

    final dapKg = ((p * profile.phosphorusFactor) / 0.46) * acres;
    final nitrogenFromDap = dapKg * 0.18;
    final residualNitrogen =
        ((n * profile.nitrogenFactor * acres) - nitrogenFromDap)
            .clamp(0.0, double.infinity)
            .toDouble();
    final ureaKg = residualNitrogen / 0.46;
    final mopKg = ((k * profile.potashFactor) / 0.60) * acres;

    return SoilDosageEntity(
      crop: crop,
      soilType: soilType,
      acres: acres,
      ureaKg: _round1(ureaKg),
      dapKg: _round1(dapKg),
      mopKg: _round1(mopKg),
      recommendedPh: profile.typicalPh,
    );
  }

  double _round1(double value) => (value * 10).roundToDouble() / 10;
}
