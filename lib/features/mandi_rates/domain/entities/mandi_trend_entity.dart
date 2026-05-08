import 'package:equatable/equatable.dart';
import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';

enum PriceTrendDirection { rising, falling, steady }

class MandiTrendEntity extends Equatable {
  final CropType crop;
  final double latestPrice;
  final double weekAgoPrice;
  final double sevenDayAverage;
  final PriceTrendDirection direction;

  const MandiTrendEntity({
    required this.crop,
    required this.latestPrice,
    required this.weekAgoPrice,
    required this.sevenDayAverage,
    required this.direction,
  });

  double get delta => latestPrice - weekAgoPrice;

  double get deltaPercent =>
      weekAgoPrice == 0 ? 0 : (delta / weekAgoPrice) * 100;

  @override
  List<Object?> get props =>
      [crop, latestPrice, weekAgoPrice, sevenDayAverage, direction];
}
