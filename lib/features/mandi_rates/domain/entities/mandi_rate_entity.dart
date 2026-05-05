import 'package:equatable/equatable.dart';
import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';

class MandiRateEntity extends Equatable {
  final String id;
  final String mandiName;
  final String stateName;
  final CropType crop;
  final double modalPricePerQuintal;
  final double mspPerQuintal;
  final double arrivalsTonnes;
  final double latitude;
  final double longitude;

  const MandiRateEntity({
    required this.id,
    required this.mandiName,
    required this.stateName,
    required this.crop,
    required this.modalPricePerQuintal,
    required this.mspPerQuintal,
    required this.arrivalsTonnes,
    this.latitude = 0,
    this.longitude = 0,
  });

  double get mspDelta => modalPricePerQuintal - mspPerQuintal;
  bool get isAboveMsp => mspDelta >= 0;

  @override
  List<Object?> get props => [
        id,
        mandiName,
        stateName,
        crop,
        modalPricePerQuintal,
        mspPerQuintal,
        arrivalsTonnes,
        latitude,
        longitude,
      ];
}
