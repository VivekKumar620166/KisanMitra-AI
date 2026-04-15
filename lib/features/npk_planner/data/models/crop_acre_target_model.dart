import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';

class CropAcreTargetModel {
  final CropType crop;
  final double nKgPerAcre;
  final double pKgPerAcre;
  final double kKgPerAcre;

  const CropAcreTargetModel({
    required this.crop,
    required this.nKgPerAcre,
    required this.pKgPerAcre,
    required this.kKgPerAcre,
  });
}
