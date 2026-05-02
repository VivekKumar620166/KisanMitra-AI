import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../../domain/entities/soil_profile.dart';
import '../../domain/repositories/npk_planner_repository.dart';
import '../datasources/npk_local_ds.dart';
import '../datasources/soil_profile_ds.dart';

class NpkPlannerRepositoryImpl implements NpkPlannerRepository {
  final NpkLocalDataSource _local;
  final SoilProfileDataSource _soils;

  const NpkPlannerRepositoryImpl(
    this._local, {
    SoilProfileDataSource soils = const StandardSoilProfileDataSource(),
  }) : _soils = soils;

  @override
  (double n, double p, double k) getCropAcreTargets(CropType crop) {
    final model = _local.readTargetForCrop(crop);
    return (model.nKgPerAcre, model.pKgPerAcre, model.kKgPerAcre);
  }

  @override
  SoilProfile getSoilProfile(SoilType type) => _soils.readProfile(type).toEntity();
}
