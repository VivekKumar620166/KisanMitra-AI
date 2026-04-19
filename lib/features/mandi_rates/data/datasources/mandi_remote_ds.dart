import '../models/mandi_rate_model.dart';

abstract class MandiRemoteDataSource {
  Future<List<MandiRateModel>> fetchLatestFeed();
}

class OfflineFallbackMandiRemoteDataSource implements MandiRemoteDataSource {
  const OfflineFallbackMandiRemoteDataSource();

  @override
  Future<List<MandiRateModel>> fetchLatestFeed() async {
    throw StateError('Offline edge mode: falling back to cached mandi ledger');
  }
}
