import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';

abstract class NpkPlannerRepository {
  (double n, double p, double k) getCropAcreTargets(CropType crop);
}
