import 'calculate_soil_dosage_usecase.dart';

class ConvertFertilizerUnitsUseCase {
  static const double kgPerBag = 50;
  static const double kgPerQuintal = 100;
  static const double hectaresPerAcre = 0.404686;

  const ConvertFertilizerUnitsUseCase();

  double kgToBags(double kg) {
    if (kg < 0) throw const DosageInputException('Mass cannot be negative');
    return kg / kgPerBag;
  }

  double kgToQuintals(double kg) {
    if (kg < 0) throw const DosageInputException('Mass cannot be negative');
    return kg / kgPerQuintal;
  }

  double acresToHectares(double acres) {
    if (acres < 0) throw const DosageInputException('Area cannot be negative');
    return acres * hectaresPerAcre;
  }

  String describeBags(double kg) {
    final bags = kgToBags(kg);
    final whole = bags.floor();
    final leftoverKg = ((bags - whole) * kgPerBag).round();
    return leftoverKg > 0 ? '$whole bag(s) + ${leftoverKg}kg' : '$whole bag(s)';
  }
}
