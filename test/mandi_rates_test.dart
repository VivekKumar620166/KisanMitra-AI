import 'package:flutter_test/flutter_test.dart';
import 'package:kisanmitra_ai/features/crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import 'package:kisanmitra_ai/features/mandi_rates/data/datasources/mandi_cache_ds.dart';
import 'package:kisanmitra_ai/features/mandi_rates/data/datasources/mandi_local_ds.dart';
import 'package:kisanmitra_ai/features/mandi_rates/data/repositories/mandi_history_repository_impl.dart';
import 'package:kisanmitra_ai/features/mandi_rates/data/repositories/mandi_repository_impl.dart';
import 'package:kisanmitra_ai/features/mandi_rates/domain/entities/mandi_rate_entity.dart';
import 'package:kisanmitra_ai/features/mandi_rates/domain/entities/mandi_trend_entity.dart';
import 'package:kisanmitra_ai/features/mandi_rates/domain/repositories/mandi_repository.dart';
import 'package:kisanmitra_ai/features/mandi_rates/domain/usecases/analyze_mandi_trend_usecase.dart';
import 'package:kisanmitra_ai/features/mandi_rates/domain/usecases/nearest_mandi_usecase.dart';
import 'package:kisanmitra_ai/features/mandi_rates/domain/usecases/sync_mandi_rates_usecase.dart';

class _CountingMandiRepository implements MandiRepository {
  _CountingMandiRepository(this._inner);

  final MandiRepository _inner;
  int calls = 0;

  @override
  Future<List<MandiRateEntity>> fetchMandiRates({
    String? stateName,
    CropType? crop,
  }) {
    calls++;
    return _inner.fetchMandiRates(stateName: stateName, crop: crop);
  }

  @override
  List<String> availableStates() => _inner.availableStates();
}

class _FailingMandiRepository implements MandiRepository {
  @override
  Future<List<MandiRateEntity>> fetchMandiRates({
    String? stateName,
    CropType? crop,
  }) async =>
      throw StateError('mandi api down');

  @override
  List<String> availableStates() => const [];
}

Future<void> _seedCache(MandiCacheDataSource cache, DateTime storedAt) async {
  final models = await SeededMandiLocalDataSource().readRates();
  await cache.write(models, storedAt);
}

void main() {
  group('mandi cache', () {
    test('serves a fresh cache without touching the network', () async {
      final cache = InMemoryMandiCacheDataSource();
      final repo = _CountingMandiRepository(
        MandiRepositoryImpl(SeededMandiLocalDataSource()),
      );
      final sync = SyncMandiRatesUseCase(repo, cache,
          ttl: const Duration(hours: 6));
      final now = DateTime(2026, 12, 7, 12);
      await _seedCache(cache, now);

      final result = await sync(now: now);

      expect(result.fromCache, isTrue);
      expect(result.servedStale, isFalse);
      expect(result.rates, isNotEmpty);
      expect(repo.calls, 0);
    });

    test('refreshes once the cached feed goes stale', () async {
      final cache = InMemoryMandiCacheDataSource();
      final repo = _CountingMandiRepository(
        MandiRepositoryImpl(SeededMandiLocalDataSource()),
      );
      final sync = SyncMandiRatesUseCase(repo, cache,
          ttl: const Duration(hours: 6));
      final now = DateTime(2026, 12, 7, 12);
      await _seedCache(cache, now.subtract(const Duration(hours: 7)));

      final result = await sync(now: now);

      expect(result.fromCache, isFalse);
      expect(repo.calls, 1);
    });

    test('falls back to the stale feed when the refresh fails', () async {
      final cache = InMemoryMandiCacheDataSource();
      final sync = SyncMandiRatesUseCase(_FailingMandiRepository(), cache,
          ttl: const Duration(hours: 6));
      final now = DateTime(2026, 12, 7, 12);
      await _seedCache(cache, now.subtract(const Duration(hours: 7)));

      final result = await sync(now: now);

      expect(result.fromCache, isTrue);
      expect(result.servedStale, isTrue);
      expect(result.rates.length, 6);
    });
  });

  group('mandi analytics', () {
    test('classifies the seven day trend per crop', () {
      final analyze = AnalyzeMandiTrendUseCase(const MandiHistoryRepositoryImpl());

      final rising = analyze(CropType.wheat);
      expect(rising.direction, PriceTrendDirection.rising);
      expect(rising.delta, closeTo(90, 0.001));

      expect(analyze(CropType.paddy).direction, PriceTrendDirection.falling);
      expect(analyze(CropType.cotton).direction, PriceTrendDirection.steady);
    });

    test('ranks the closest mandi for a location', () async {
      final nearest =
          NearestMandiUseCase(MandiRepositoryImpl(SeededMandiLocalDataSource()));

      final ranked =
          await nearest(latitude: 30.7046, longitude: 76.2218, limit: 1);
      expect(ranked.single.mandiName, 'Khanna APMC');

      await expectLater(
        nearest(latitude: 30.7046, longitude: 76.2218, limit: 0),
        throwsA(isA<MandiQueryException>()),
      );
    });
  });
}
