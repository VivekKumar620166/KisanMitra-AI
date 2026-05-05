import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../../domain/entities/mandi_rate_entity.dart';

class MandiRateModel {
  final String id;
  final String mandiName;
  final String stateName;
  final CropType crop;
  final double modalPricePerQuintal;
  final double mspPerQuintal;
  final double arrivalsTonnes;
  final double latitude;
  final double longitude;

  const MandiRateModel({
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

  factory MandiRateModel.fromEntity(MandiRateEntity e) => MandiRateModel(
        id: e.id,
        mandiName: e.mandiName,
        stateName: e.stateName,
        crop: e.crop,
        modalPricePerQuintal: e.modalPricePerQuintal,
        mspPerQuintal: e.mspPerQuintal,
        arrivalsTonnes: e.arrivalsTonnes,
        latitude: e.latitude,
        longitude: e.longitude,
      );

  MandiRateEntity toEntity() => MandiRateEntity(
        id: id,
        mandiName: mandiName,
        stateName: stateName,
        crop: crop,
        modalPricePerQuintal: modalPricePerQuintal,
        mspPerQuintal: mspPerQuintal,
        arrivalsTonnes: arrivalsTonnes,
        latitude: latitude,
        longitude: longitude,
      );
}
