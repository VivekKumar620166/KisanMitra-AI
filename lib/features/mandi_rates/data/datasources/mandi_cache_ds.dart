import '../models/cached_mandi_feed.dart';
import '../models/mandi_rate_model.dart';

abstract class MandiCacheDataSource {
  Future<CachedMandiFeed?> read();
  Future<void> write(List<MandiRateModel> rates, DateTime storedAt);
  Future<void> clear();
}

class InMemoryMandiCacheDataSource implements MandiCacheDataSource {
  CachedMandiFeed? _feed;

  @override
  Future<CachedMandiFeed?> read() async => _feed;

  @override
  Future<void> write(List<MandiRateModel> rates, DateTime storedAt) async {
    _feed = CachedMandiFeed(rates: List.of(rates), storedAt: storedAt);
  }

  @override
  Future<void> clear() async {
    _feed = null;
  }
}
