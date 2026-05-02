import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../entities/soil_profile.dart';

abstract class NpkPlannerRepository {
  (double n, double p, double k) getCropAcreTargets(CropType crop);
  SoilProfile getSoilProfile(SoilType type);
}
