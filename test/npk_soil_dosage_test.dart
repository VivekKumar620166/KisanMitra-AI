import 'package:flutter_test/flutter_test.dart';
import 'package:kisanmitra_ai/features/crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import 'package:kisanmitra_ai/features/npk_planner/data/datasources/npk_local_ds.dart';
import 'package:kisanmitra_ai/features/npk_planner/data/repositories/npk_planner_repository_impl.dart';
import 'package:kisanmitra_ai/features/npk_planner/domain/entities/soil_profile.dart';
import 'package:kisanmitra_ai/features/npk_planner/domain/usecases/calculate_soil_dosage_usecase.dart';
import 'package:kisanmitra_ai/features/npk_planner/domain/usecases/convert_fertilizer_units_usecase.dart';

void main() {
  final repo = NpkPlannerRepositoryImpl(AgronomyStandardLocalDataSource());
  final calculate = CalculateSoilDosageUseCase(repo);

  test('computes a soil adjusted wheat dose', () {
    final dose = calculate(
      crop: CropType.wheat,
      soilType: SoilType.alluvial,
      acres: 2,
    );

    expect(dose.dapKg, closeTo(108.7, 0.1));
    expect(dose.mopKg, closeTo(50.0, 0.1));
    expect(dose.ureaKg, closeTo(164.0, 0.2));
    expect(dose.totalFertilizerKg, closeTo(322.7, 0.2));
    expect(dose.recommendedPh, 7.0);
  });

  test('locks up more nutrient factors on red soil than on loamy soil', () {
    final red = calculate(crop: CropType.wheat, soilType: SoilType.red, acres: 1);
    final loamy =
        calculate(crop: CropType.wheat, soilType: SoilType.loamy, acres: 1);

    expect(red.dapKg, greaterThan(loamy.dapKg));
    expect(red.mopKg, greaterThan(loamy.mopKg));
    expect(red.ureaKg, greaterThan(loamy.ureaKg));
  });

  test('rejects acreage outside the supported band', () {
    expect(
      () => calculate(
          crop: CropType.wheat, soilType: SoilType.alluvial, acres: 0),
      throwsA(isA<DosageInputException>()),
    );
    expect(
      () => calculate(
          crop: CropType.wheat, soilType: SoilType.alluvial, acres: -2),
      throwsA(isA<DosageInputException>()),
    );
    expect(
      () => calculate(
          crop: CropType.wheat, soilType: SoilType.alluvial, acres: 501),
      throwsA(isA<DosageInputException>()),
    );
    expect(
      calculate(crop: CropType.wheat, soilType: SoilType.alluvial, acres: 500)
          .acres,
      500,
    );
  });

  test('converts fertilizer mass and area for the label', () {
    const convert = ConvertFertilizerUnitsUseCase();

    expect(convert.kgToBags(100), 2.0);
    expect(convert.kgToQuintals(250), 2.5);
    expect(convert.acresToHectares(1), closeTo(0.404686, 1e-6));
    expect(convert.describeBags(125), '2 bag(s) + 25kg');
    expect(convert.describeBags(100), '2 bag(s)');
    expect(
      () => convert.kgToBags(-1),
      throwsA(isA<DosageInputException>()),
    );
  });
}
