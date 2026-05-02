import 'package:equatable/equatable.dart';

enum SoilType { alluvial, black, red, loamy }

/// Per-soil nutrient behaviour used to nudge the base crop target. A factor
/// above 1.0 means the soil loses or locks up that nutrient, so more fertilizer
/// is needed to hit the same dose.
class SoilProfile extends Equatable {
  final SoilType type;
  final double nitrogenFactor;
  final double phosphorusFactor;
  final double potashFactor;
  final double typicalPh;

  const SoilProfile({
    required this.type,
    required this.nitrogenFactor,
    required this.phosphorusFactor,
    required this.potashFactor,
    required this.typicalPh,
  });

  @override
  List<Object?> get props =>
      [type, nitrogenFactor, phosphorusFactor, potashFactor, typicalPh];
}
