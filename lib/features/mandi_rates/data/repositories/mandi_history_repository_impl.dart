import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../../domain/entities/mandi_price_point.dart';
import '../../domain/repositories/mandi_history_repository.dart';
import '../datasources/mandi_history_ds.dart';

class MandiHistoryRepositoryImpl implements MandiHistoryRepository {
  final MandiHistoryDataSource _local;

  const MandiHistoryRepositoryImpl(
      [this._local = const SeededMandiHistoryDataSource()]);

  @override
  List<MandiPricePoint> readWindow(CropType crop, {int days = 7}) =>
      _local.readWindow(crop, days: days);
}
