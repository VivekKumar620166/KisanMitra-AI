import 'dart:convert';

import '../entities/outbox_entry.dart';
import '../repositories/outbox_repository.dart';

class EnqueueOutboxItemUseCase {
  final OutboxRepository _repository;
  final DateTime Function() _clock;

  EnqueueOutboxItemUseCase(this._repository, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  Future<OutboxEntry> call({
    required SyncKind kind,
    required Map<String, Object?> fields,
    String? idempotencyKey,
  }) {
    final createdAt = _clock();
    final entry = OutboxEntry(
      idempotencyKey: idempotencyKey ?? '${kind.name}-${createdAt.microsecondsSinceEpoch}',
      kind: kind,
      payloadJson: jsonEncode(fields),
      createdAt: createdAt,
    );
    return _repository.enqueue(entry);
  }
}
