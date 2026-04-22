import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../../domain/repositories/npk_planner_repository.dart';
import '../datasources/npk_local_ds.dart';

class NpkPlannerRepositoryImpl implements NpkPlannerRepository {
  final NpkLocalDataSource _local;

  const NpkPlannerRepositoryImpl(this._local);

  @override
  (double n, double p, double k) getCropAcreTargets(CropType crop) {
    final model = _local.readTargetForCrop(crop);
    return (model.nKgPerAcre, model.pKgPerAcre, model.kKgPerAcre);
  }
}
