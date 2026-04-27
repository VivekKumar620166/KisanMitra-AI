import '../entities/crop_diagnosis_entity.dart';

abstract class CropAdvisorRepository {
  Future<List<CropDiagnosisEntity>> loadOutbox();
  Future<List<CropDiagnosisEntity>> queueReport({
    required CropType crop,
    required String leafCondition,
  });
  Future<List<CropDiagnosisEntity>> syncPendingReports();
  Future<List<CropDiagnosisEntity>> clearSyncedReports();
}
