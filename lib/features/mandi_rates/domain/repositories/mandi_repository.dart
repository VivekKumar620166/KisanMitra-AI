import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../entities/mandi_rate_entity.dart';

abstract class MandiRepository {
  Future<List<MandiRateEntity>> fetchMandiRates({
    String? stateName,
    CropType? crop,
  });
  List<String> availableStates();
}
