import 'mandi_rate_model.dart';

class CachedMandiFeed {
  final List<MandiRateModel> rates;
  final DateTime storedAt;

  const CachedMandiFeed({required this.rates, required this.storedAt});

  bool isStale(Duration ttl, DateTime now) => now.difference(storedAt) > ttl;
}
