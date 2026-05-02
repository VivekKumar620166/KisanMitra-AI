import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/outbox_entry.dart';
import '../../domain/repositories/outbox_repository.dart';
import '../../domain/usecases/enqueue_outbox_item_usecase.dart';
import '../../domain/usecases/flush_outbox_usecase.dart';

sealed class OutboxEvent extends Equatable {
  const OutboxEvent();

  @override
  List<Object?> get props => [];
}

class OutboxLoaded extends OutboxEvent {
  const OutboxLoaded();
}

class FarmLogQueued extends OutboxEvent {
  final String crop;
  final String note;

  const FarmLogQueued({required this.crop, required this.note});

  @override
  List<Object?> get props => [crop, note];
}

class ConnectivityRestored extends OutboxEvent {
  const ConnectivityRestored();
}

class OutboxState extends Equatable {
  final List<OutboxEntry> entries;
  final bool isFlushing;
  final int totalSent;
  final int totalFailed;

  const OutboxState({
    this.entries = const [],
    this.isFlushing = false,
    this.totalSent = 0,
    this.totalFailed = 0,
  });

  List<OutboxEntry> get pending =>
      entries.where((e) => e.isAwaitingSync).toList(growable: false);

  OutboxState copyWith({
    List<OutboxEntry>? entries,
    bool? isFlushing,
    int? totalSent,
    int? totalFailed,
  }) {
    return OutboxState(
      entries: entries ?? this.entries,
      isFlushing: isFlushing ?? this.isFlushing,
      totalSent: totalSent ?? this.totalSent,
      totalFailed: totalFailed ?? this.totalFailed,
    );
  }

  @override
  List<Object?> get props => [entries, isFlushing, totalSent, totalFailed];
}

class OutboxBloc extends Bloc<OutboxEvent, OutboxState> {
  final OutboxRepository _repository;
  final EnqueueOutboxItemUseCase _enqueue;
  final FlushOutboxUseCase _flush;

  OutboxBloc({
    required OutboxRepository repository,
    required EnqueueOutboxItemUseCase enqueue,
    required FlushOutboxUseCase flush,
  })  : _repository = repository,
        _enqueue = enqueue,
        _flush = flush,
        super(const OutboxState()) {
    on<OutboxLoaded>(_onLoad);
    on<FarmLogQueued>(_onQueueFarmLog);
    on<ConnectivityRestored>(_onConnectivityRestored);
  }

  Future<void> _onLoad(OutboxLoaded _, Emitter<OutboxState> emit) async {
    emit(state.copyWith(entries: await _repository.loadAll()));
  }

  Future<void> _onQueueFarmLog(
    FarmLogQueued event,
    Emitter<OutboxState> emit,
  ) async {
    await _enqueue(
      kind: SyncKind.farmLog,
      fields: {'crop': event.crop, 'note': event.note},
    );
    emit(state.copyWith(entries: await _repository.loadAll()));
  }

  Future<void> _onConnectivityRestored(
    ConnectivityRestored _,
    Emitter<OutboxState> emit,
  ) async {
    if (state.pending.isEmpty) return;
    emit(state.copyWith(isFlushing: true));
    final outcome = await _flush();
    emit(OutboxState(
      entries: await _repository.loadAll(),
      isFlushing: false,
      totalSent: state.totalSent + outcome.sent,
      totalFailed: state.totalFailed + outcome.failed,
    ));
  }
}
