import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../models/crop_acre_target_model.dart';

abstract class NpkLocalDataSource {
  CropAcreTargetModel readTargetForCrop(CropType crop);
}

class AgronomyStandardLocalDataSource implements NpkLocalDataSource {
  static const Map<CropType, CropAcreTargetModel> _targets = {
    CropType.wheat: CropAcreTargetModel(crop: CropType.wheat, nKgPerAcre: 50, pKgPerAcre: 25, kKgPerAcre: 15),
    CropType.paddy: CropAcreTargetModel(crop: CropType.paddy, nKgPerAcre: 48, pKgPerAcre: 24, kKgPerAcre: 16),
    CropType.cotton: CropAcreTargetModel(crop: CropType.cotton, nKgPerAcre: 40, pKgPerAcre: 20, kKgPerAcre: 20),
    CropType.maize: CropAcreTargetModel(crop: CropType.maize, nKgPerAcre: 52, pKgPerAcre: 26, kKgPerAcre: 18),
  };

  @override
  CropAcreTargetModel readTargetForCrop(CropType crop) => _targets[crop]!;
}
