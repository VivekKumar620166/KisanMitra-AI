import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../entities/npk_recommendation_entity.dart';
import '../repositories/npk_planner_repository.dart';

class CalculateNpkDoseUseCase {
  final NpkPlannerRepository _repository;

  const CalculateNpkDoseUseCase(this._repository);

  NpkRecommendationEntity call({
    required CropType crop,
    required double acres,
    double soilPh = 7.0,
  }) {
    if (acres <= 0) {
      return NpkRecommendationEntity(
        crop: crop,
        acres: acres,
        soilPh: soilPh,
        ureaKg: 0,
        dapKg: 0,
        mopKg: 0,
      );
    }
    final (n, p, k) = _repository.getCropAcreTargets(crop);
    final dapKg = (p / 0.46) * acres;
    final nFromDap = dapKg * 0.18;
    final remainingN = ((n * acres) - nFromDap).clamp(0.0, double.infinity);
    final ureaKg = remainingN / 0.46;
    final mopKg = (k / 0.60) * acres;

    final limeKg = soilPh < 6.0 ? ((6.2 - soilPh) * 180 * acres) : 0.0;
    final gypsumKg = soilPh > 7.8 ? ((soilPh - 7.5) * 240 * acres) : 0.0;

    final roundedUrea = (ureaKg * 10).roundToDouble() / 10;
    final basalUrea = ((ureaKg * 0.5) * 10).roundToDouble() / 10;
    final topDressUrea = ((roundedUrea - basalUrea) * 10).roundToDouble() / 10;

    return NpkRecommendationEntity(
      crop: crop,
      acres: acres,
      soilPh: soilPh,
      ureaKg: roundedUrea,
      dapKg: (dapKg * 10).roundToDouble() / 10,
      mopKg: (mopKg * 10).roundToDouble() / 10,
      basalUreaKg: basalUrea,
      topDressUreaKg: topDressUrea,
      limeKg: limeKg.roundToDouble(),
      gypsumKg: gypsumKg.roundToDouble(),
    );
  }
}
