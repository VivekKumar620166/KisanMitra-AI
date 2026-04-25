import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../../domain/entities/mandi_rate_entity.dart';
import '../../domain/repositories/mandi_repository.dart';
import '../datasources/mandi_local_ds.dart';
import '../datasources/mandi_remote_ds.dart';
import '../models/mandi_rate_model.dart';

class MandiRepositoryImpl implements MandiRepository {
  final MandiLocalDataSource _local;
  final MandiRemoteDataSource _remote;

  const MandiRepositoryImpl(
    this._local, {
    MandiRemoteDataSource remote = const OfflineFallbackMandiRemoteDataSource(),
  }) : _remote = remote;

  @override
  Future<List<MandiRateEntity>> fetchMandiRates({
    String? stateName,
    CropType? crop,
  }) async {
    List<MandiRateModel> rows;
    try {
      rows = await _remote.fetchLatestFeed();
    } catch (_) {
      rows = await _local.readRates();
    }
    return rows
        .where((row) {
          final matchesState = stateName == null || row.stateName == stateName;
          final matchesCrop = crop == null || row.crop == crop;
          return matchesState && matchesCrop;
        })
        .map((m) => m.toEntity())
        .toList();
  }

  @override
  List<String> availableStates() => _local.availableStates();
}
