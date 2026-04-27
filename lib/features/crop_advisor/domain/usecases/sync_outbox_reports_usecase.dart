import '../entities/crop_diagnosis_entity.dart';
import '../repositories/crop_advisor_repository.dart';

class SyncOutboxReportsUseCase {
  final CropAdvisorRepository _repository;

  const SyncOutboxReportsUseCase(this._repository);

  Future<List<CropDiagnosisEntity>> call() => _repository.syncPendingReports();
}
