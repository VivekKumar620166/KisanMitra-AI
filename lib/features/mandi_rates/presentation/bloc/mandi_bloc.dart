import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../../domain/entities/mandi_rate_entity.dart';
import '../../domain/usecases/get_mandi_rates_usecase.dart';

sealed class MandiEvent extends Equatable {
  const MandiEvent();

  @override
  List<Object?> get props => [];
}

class MandiRatesLoaded extends MandiEvent {
  const MandiRatesLoaded();
}

class MandiStateFilterChanged extends MandiEvent {
  final String? stateName;

  const MandiStateFilterChanged(this.stateName);

  @override
  List<Object?> get props => [stateName];
}

class MandiCropFilterChanged extends MandiEvent {
  final CropType? crop;

  const MandiCropFilterChanged(this.crop);

  @override
  List<Object?> get props => [crop];
}

class MandiState extends Equatable {
  final List<MandiRateEntity> rates;
  final List<String> states;
  final String? selectedState;
  final CropType? selectedCrop;
  final bool isLoading;

  const MandiState({
    this.rates = const [],
    this.states = const [],
    this.selectedState,
    this.selectedCrop,
    this.isLoading = false,
  });

  @override
  List<Object?> get props => [rates, states, selectedState, selectedCrop, isLoading];
}

class MandiBloc extends Bloc<MandiEvent, MandiState> {
  final GetMandiRatesUseCase _getRates;

  MandiBloc({required GetMandiRatesUseCase getRates})
      : _getRates = getRates,
        super(MandiState(states: getRates.availableStates())) {
    on<MandiRatesLoaded>(_onReload);
    on<MandiStateFilterChanged>((e, emit) async {
      await _emitFiltered(emit, stateName: e.stateName, crop: state.selectedCrop);
    });
    on<MandiCropFilterChanged>((e, emit) async {
      await _emitFiltered(emit, stateName: state.selectedState, crop: e.crop);
    });
  }

  Future<void> _onReload(MandiRatesLoaded _, Emitter<MandiState> emit) =>
      _emitFiltered(emit, stateName: state.selectedState, crop: state.selectedCrop);

  Future<void> _emitFiltered(
    Emitter<MandiState> emit, {
    required String? stateName,
    required CropType? crop,
  }) async {
    emit(MandiState(
      rates: state.rates,
      states: state.states,
      selectedState: stateName,
      selectedCrop: crop,
      isLoading: true,
    ));
    final list = await _getRates(stateName: stateName, crop: crop);
    emit(MandiState(
      rates: list,
      states: _getRates.availableStates(),
      selectedState: stateName,
      selectedCrop: crop,
      isLoading: false,
    ));
  }
}
