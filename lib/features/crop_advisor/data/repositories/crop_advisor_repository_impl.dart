import '../../../../core/constants/agri_l10n.dart';
import '../../domain/entities/crop_diagnosis_entity.dart';
import '../../domain/repositories/crop_advisor_repository.dart';
import '../datasources/crop_advisor_local_ds.dart';
import '../datasources/crop_advisor_remote_ds.dart';
import '../models/crop_diagnosis_model.dart';

class CropAdvisorRepositoryImpl implements CropAdvisorRepository {
  final CropAdvisorLocalDataSource _local;
  final CropAdvisorRemoteDataSource _remote;

  CropAdvisorRepositoryImpl({
    required CropAdvisorLocalDataSource local,
    required CropAdvisorRemoteDataSource remote,
  })  : _local = local,
        _remote = remote;

  @override
  Future<List<CropDiagnosisEntity>> loadOutbox() async {
    final models = await _local.readOutbox();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<CropDiagnosisEntity>> queueReport({
    required CropType crop,
    required String leafCondition,
  }) async {
    final current = await _local.readOutbox();
    final entry = CropDiagnosisModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      crop: crop,
      leafCondition: leafCondition,
      advisorySummary: const AgriL10n(AgriLocale.en).queuedLocallySummary,
      syncStatus: OutboxSyncStatus.queued,
      createdAt: DateTime.now(),
    );
    final updated = [entry, ...current];
    await _local.writeOutbox(updated);
    return updated.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<CropDiagnosisEntity>> syncPendingReports() async {
    final current = await _local.readOutbox();
    final updated = <CropDiagnosisModel>[];
    for (final item in current) {
      if (item.syncStatus == OutboxSyncStatus.synced) {
        updated.add(item);
        continue;
      }
      final advice = await _remote.analyzeLeafSymptom(
        crop: item.crop,
        leafCondition: item.leafCondition,
      );
      updated.add(
        CropDiagnosisModel(
          id: item.id,
          crop: item.crop,
          leafCondition: item.leafCondition,
          advisorySummary: advice,
          syncStatus: OutboxSyncStatus.synced,
          createdAt: item.createdAt,
        ),
      );
    }
    await _local.writeOutbox(updated);
    return updated.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<CropDiagnosisEntity>> clearSyncedReports() async {
    final current = await _local.readOutbox();
    final remaining = current.where((item) => item.syncStatus != OutboxSyncStatus.synced).toList();
    await _local.writeOutbox(remaining);
    return remaining.map((m) => m.toEntity()).toList();
  }
}
