import 'package:equatable/equatable.dart';

enum CropType { wheat, paddy, cotton, maize }

enum OutboxSyncStatus { queued, synced, failed }

class CropDiagnosisEntity extends Equatable {
  final String id;
  final CropType crop;
  final String leafCondition;
  final String advisorySummary;
  final OutboxSyncStatus syncStatus;
  final DateTime createdAt;

  const CropDiagnosisEntity({
    required this.id,
    required this.crop,
    required this.leafCondition,
    required this.advisorySummary,
    required this.syncStatus,
    required this.createdAt,
  });

  CropDiagnosisEntity copyWith({
    OutboxSyncStatus? syncStatus,
    String? advisorySummary,
  }) {
    return CropDiagnosisEntity(
      id: id,
      crop: crop,
      leafCondition: leafCondition,
      advisorySummary: advisorySummary ?? this.advisorySummary,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt,
    );
  }

  @override
  List<Object?> get props => [id, crop, leafCondition, advisorySummary, syncStatus, createdAt];
}
