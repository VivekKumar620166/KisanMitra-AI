import '../../domain/entities/crop_diagnosis_entity.dart';

class CropDiagnosisModel {
  final String id;
  final CropType crop;
  final String leafCondition;
  final String advisorySummary;
  final OutboxSyncStatus syncStatus;
  final DateTime createdAt;

  const CropDiagnosisModel({
    required this.id,
    required this.crop,
    required this.leafCondition,
    required this.advisorySummary,
    required this.syncStatus,
    required this.createdAt,
  });

  factory CropDiagnosisModel.fromEntity(CropDiagnosisEntity e) => CropDiagnosisModel(
        id: e.id,
        crop: e.crop,
        leafCondition: e.leafCondition,
        advisorySummary: e.advisorySummary,
        syncStatus: e.syncStatus,
        createdAt: e.createdAt,
      );

  CropDiagnosisEntity toEntity() => CropDiagnosisEntity(
        id: id,
        crop: crop,
        leafCondition: leafCondition,
        advisorySummary: advisorySummary,
        syncStatus: syncStatus,
        createdAt: createdAt,
      );
}
