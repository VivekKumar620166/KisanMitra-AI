import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../entities/mandi_rate_entity.dart';
import '../repositories/mandi_repository.dart';

class GetMandiRatesUseCase {
  final MandiRepository _repository;

  const GetMandiRatesUseCase(this._repository);

  Future<List<MandiRateEntity>> call({
    String? stateName,
    CropType? crop,
  }) =>
      _repository.fetchMandiRates(stateName: stateName, crop: crop);

  List<String> availableStates() => _repository.availableStates();
}
