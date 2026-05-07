import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../../data/datasources/mandi_cache_ds.dart';
import '../../data/models/mandi_rate_model.dart';
import '../entities/mandi_rate_entity.dart';
import '../entities/mandi_sync_result.dart';
import '../repositories/mandi_repository.dart';

class SyncMandiRatesUseCase {
  final MandiRepository _repository;
  final MandiCacheDataSource _cache;
  final Duration ttl;

  const SyncMandiRatesUseCase(
    this._repository,
    this._cache, {
    this.ttl = const Duration(hours: 6),
  });

  Future<MandiSyncResult> call({
    String? stateName,
    CropType? crop,
    bool forceRefresh = false,
    DateTime? now,
  }) async {
    final at = now ?? DateTime.now();
    final cached = await _cache.read();

    if (cached != null && !forceRefresh && !cached.isStale(ttl, at)) {
      return MandiSyncResult(
        rates: _filter(_toEntities(cached.rates), stateName, crop),
        fromCache: true,
        servedStale: false,
      );
    }

    try {
      final live = await _repository.fetchMandiRates();
      await _cache.write(live.map(MandiRateModel.fromEntity).toList(), at);
      return MandiSyncResult(
        rates: _filter(live, stateName, crop),
        fromCache: false,
        servedStale: false,
      );
    } catch (_) {
      if (cached != null) {
        return MandiSyncResult(
          rates: _filter(_toEntities(cached.rates), stateName, crop),
          fromCache: true,
          servedStale: true,
        );
      }
      rethrow;
    }
  }

  List<MandiRateEntity> _toEntities(List<MandiRateModel> models) =>
      models.map((m) => m.toEntity()).toList();

  List<MandiRateEntity> _filter(
    List<MandiRateEntity> rows,
    String? stateName,
    CropType? crop,
  ) =>
      rows
          .where((r) =>
              (stateName == null || r.stateName == stateName) &&
              (crop == null || r.crop == crop))
          .toList();
}
