import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../entities/mandi_trend_entity.dart';
import '../repositories/mandi_history_repository.dart';

class AnalyzeMandiTrendUseCase {
  final MandiHistoryRepository _history;

  const AnalyzeMandiTrendUseCase(this._history);

  MandiTrendEntity call(CropType crop, {int window = 7}) {
    final series = _history.readWindow(crop, days: window);
    if (series.isEmpty) {
      return MandiTrendEntity(
        crop: crop,
        latestPrice: 0,
        weekAgoPrice: 0,
        sevenDayAverage: 0,
        direction: PriceTrendDirection.steady,
      );
    }

    final latest = series.last.modalPricePerQuintal;
    final oldest = series.first.modalPricePerQuintal;
    final average =
        series.fold<double>(0, (sum, p) => sum + p.modalPricePerQuintal) /
            series.length;

    final changePercent = oldest == 0 ? 0.0 : ((latest - oldest) / oldest) * 100;
    final direction = changePercent.abs() < 1.0
        ? PriceTrendDirection.steady
        : (changePercent > 0
            ? PriceTrendDirection.rising
            : PriceTrendDirection.falling);

    return MandiTrendEntity(
      crop: crop,
      latestPrice: latest,
      weekAgoPrice: oldest,
      sevenDayAverage: average,
      direction: direction,
    );
  }
}
