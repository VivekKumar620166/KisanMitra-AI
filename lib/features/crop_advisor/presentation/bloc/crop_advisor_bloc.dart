import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/agri_l10n.dart';
import '../../domain/entities/crop_diagnosis_entity.dart';
import '../../domain/repositories/crop_advisor_repository.dart';
import '../../domain/usecases/sync_outbox_reports_usecase.dart';

sealed class CropAdvisorEvent extends Equatable {
  const CropAdvisorEvent();

  @override
  List<Object?> get props => [];
}

class LocaleChanged extends CropAdvisorEvent {
  final AgriLocale locale;

  const LocaleChanged(this.locale);

  @override
  List<Object?> get props => [locale];
}

class AdvisorCropSelected extends CropAdvisorEvent {
  final CropType crop;

  const AdvisorCropSelected(this.crop);

  @override
  List<Object?> get props => [crop];
}

class QueueLeafInspection extends CropAdvisorEvent {
  final String symptom;

  const QueueLeafInspection(this.symptom);

  @override
  List<Object?> get props => [symptom];
}

class SyncOutboxRequested extends CropAdvisorEvent {
  const SyncOutboxRequested();
}

class ClearSyncedRequested extends CropAdvisorEvent {
  const ClearSyncedRequested();
}

class CropAdvisorState extends Equatable {
  final AgriLocale locale;
  final CropType selectedCrop;
  final List<CropDiagnosisEntity> outbox;
  final bool isSyncing;

  const CropAdvisorState({
    this.locale = AgriLocale.en,
    this.selectedCrop = CropType.wheat,
    this.outbox = const [],
    this.isSyncing = false,
  });

  CropAdvisorState copyWith({
    AgriLocale? locale,
    CropType? selectedCrop,
    List<CropDiagnosisEntity>? outbox,
    bool? isSyncing,
  }) {
    return CropAdvisorState(
      locale: locale ?? this.locale,
      selectedCrop: selectedCrop ?? this.selectedCrop,
      outbox: outbox ?? this.outbox,
      isSyncing: isSyncing ?? this.isSyncing,
    );
  }

  @override
  List<Object?> get props => [locale, selectedCrop, outbox, isSyncing];
}

class CropAdvisorBloc extends Bloc<CropAdvisorEvent, CropAdvisorState> {
  final CropAdvisorRepository _repository;
  final SyncOutboxReportsUseCase _syncReports;

  CropAdvisorBloc({
    required CropAdvisorRepository repository,
    required SyncOutboxReportsUseCase syncReports,
  })  : _repository = repository,
        _syncReports = syncReports,
        super(const CropAdvisorState()) {
    on<LocaleChanged>((e, emit) => emit(state.copyWith(locale: e.locale)));
    on<AdvisorCropSelected>((e, emit) => emit(state.copyWith(selectedCrop: e.crop)));
    on<QueueLeafInspection>(_onQueueInspection);
    on<SyncOutboxRequested>(_onSyncOutbox);
    on<ClearSyncedRequested>(_onClearSynced);
  }

  Future<void> _onQueueInspection(
    QueueLeafInspection event,
    Emitter<CropAdvisorState> emit,
  ) async {
    final trimmed = event.symptom.trim();
    if (trimmed.isEmpty) return;
    final updated = await _repository.queueReport(
      crop: state.selectedCrop,
      leafCondition: trimmed,
    );
    emit(state.copyWith(outbox: updated));
  }

  Future<void> _onSyncOutbox(
    SyncOutboxRequested _,
    Emitter<CropAdvisorState> emit,
  ) async {
    if (state.outbox.isEmpty) return;
    emit(state.copyWith(isSyncing: true));
    final synced = await _syncReports();
    emit(state.copyWith(outbox: synced, isSyncing: false));
  }

  Future<void> _onClearSynced(
    ClearSyncedRequested _,
    Emitter<CropAdvisorState> emit,
  ) async {
    final updated = await _repository.clearSyncedReports();
    emit(state.copyWith(outbox: updated));
  }
}
