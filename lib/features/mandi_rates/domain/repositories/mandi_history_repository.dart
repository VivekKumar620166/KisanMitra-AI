import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../entities/mandi_price_point.dart';

abstract class MandiHistoryRepository {
  List<MandiPricePoint> readWindow(CropType crop, {int days = 7});
}
