import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../../domain/entities/npk_recommendation_entity.dart';
import '../../domain/usecases/calculate_npk_dose_usecase.dart';

sealed class NpkPlannerEvent extends Equatable {
  const NpkPlannerEvent();

  @override
  List<Object?> get props => [];
}

class NpkCropChanged extends NpkPlannerEvent {
  final CropType crop;

  const NpkCropChanged(this.crop);

  @override
  List<Object?> get props => [crop];
}

class NpkAcresChanged extends NpkPlannerEvent {
  final double acres;

  const NpkAcresChanged(this.acres);

  @override
  List<Object?> get props => [acres];
}

class NpkSoilPhChanged extends NpkPlannerEvent {
  final double soilPh;

  const NpkSoilPhChanged(this.soilPh);

  @override
  List<Object?> get props => [soilPh];
}

class NpkPlannerState extends Equatable {
  final NpkRecommendationEntity recommendation;

  const NpkPlannerState({required this.recommendation});

  @override
  List<Object?> get props => [recommendation];
}

class NpkPlannerBloc extends Bloc<NpkPlannerEvent, NpkPlannerState> {
  final CalculateNpkDoseUseCase _calculate;

  NpkPlannerBloc({
    required CalculateNpkDoseUseCase calculate,
  })  : _calculate = calculate,
        super(
          NpkPlannerState(
            recommendation: calculate(crop: CropType.wheat, acres: 2.0, soilPh: 7.0),
          ),
        ) {
    on<NpkCropChanged>((e, emit) {
      emit(
        NpkPlannerState(
          recommendation: _calculate(
            crop: e.crop,
            acres: state.recommendation.acres,
            soilPh: state.recommendation.soilPh,
          ),
        ),
      );
    });
    on<NpkAcresChanged>((e, emit) {
      emit(
        NpkPlannerState(
          recommendation: _calculate(
            crop: state.recommendation.crop,
            acres: e.acres,
            soilPh: state.recommendation.soilPh,
          ),
        ),
      );
    });
    on<NpkSoilPhChanged>((e, emit) {
      emit(
        NpkPlannerState(
          recommendation: _calculate(
            crop: state.recommendation.crop,
            acres: state.recommendation.acres,
            soilPh: e.soilPh,
          ),
        ),
      );
    });
  }
}
