import '../models/crop_diagnosis_model.dart';

abstract class CropAdvisorLocalDataSource {
  Future<List<CropDiagnosisModel>> readOutbox();
  Future<void> writeOutbox(List<CropDiagnosisModel> entries);
}

class InMemoryCropAdvisorLocalDataSource implements CropAdvisorLocalDataSource {
  List<CropDiagnosisModel> _entries = [];

  @override
  Future<List<CropDiagnosisModel>> readOutbox() async => List.unmodifiable(_entries);

  @override
  Future<void> writeOutbox(List<CropDiagnosisModel> entries) async {
    _entries = List.of(entries);
  }
}
