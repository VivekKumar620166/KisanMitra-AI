import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../../domain/entities/mandi_price_point.dart';

abstract class MandiHistoryDataSource {
  List<MandiPricePoint> readWindow(CropType crop, {int days = 7});
}

class SeededMandiHistoryDataSource implements MandiHistoryDataSource {
  const SeededMandiHistoryDataSource();

  static final DateTime _anchor = DateTime.utc(2026, 11, 30);

  static const Map<CropType, List<double>> _series = {
    CropType.wheat: [2340, 2360, 2350, 2380, 2400, 2390, 2430],
    CropType.paddy: [2300, 2320, 2330, 2310, 2290, 2280, 2270],
    CropType.cotton: [7100, 7090, 7110, 7105, 7095, 7100, 7101],
    CropType.maize: [2200, 2210, 2205, 2215, 2220, 2215, 2230],
  };

  @override
  List<MandiPricePoint> readWindow(CropType crop, {int days = 7}) {
    final prices = _series[crop] ?? const <double>[];
    final window = prices.length <= days
        ? prices
        : prices.sublist(prices.length - days);
    return [
      for (var i = 0; i < window.length; i++)
        MandiPricePoint(
          day: _anchor.add(Duration(days: i)),
          modalPricePerQuintal: window[i],
        ),
    ];
  }
}
