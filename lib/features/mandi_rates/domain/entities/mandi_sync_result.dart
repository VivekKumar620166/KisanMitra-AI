import 'package:equatable/equatable.dart';
import 'mandi_rate_entity.dart';

class MandiSyncResult extends Equatable {
  final List<MandiRateEntity> rates;
  final bool fromCache;
  final bool servedStale;

  const MandiSyncResult({
    required this.rates,
    required this.fromCache,
    required this.servedStale,
  });

  @override
  List<Object?> get props => [rates, fromCache, servedStale];
}
