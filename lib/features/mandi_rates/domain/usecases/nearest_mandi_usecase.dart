import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../entities/mandi_rate_entity.dart';
import '../geo_distance.dart';
import '../repositories/mandi_repository.dart';

class MandiQueryException implements Exception {
  final String message;

  const MandiQueryException(this.message);

  @override
  String toString() => 'MandiQueryException: $message';
}

class NearestMandiUseCase {
  final MandiRepository _repository;

  const NearestMandiUseCase(this._repository);

  Future<List<MandiRateEntity>> call({
    required double latitude,
    required double longitude,
    CropType? crop,
    int limit = 3,
  }) async {
    if (limit <= 0) {
      throw const MandiQueryException('Limit must be positive');
    }
    final rows = await _repository.fetchMandiRates(crop: crop);
    final ranked = rows
        .map((row) => _Ranked(
              row: row,
              distanceKm: haversineKm(
                latitude,
                longitude,
                row.latitude,
                row.longitude,
              ),
            ))
        .toList()
      ..sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    return ranked.take(limit).map((e) => e.row).toList();
  }
}

class _Ranked {
  final MandiRateEntity row;
  final double distanceKm;

  const _Ranked({required this.row, required this.distanceKm});
}
