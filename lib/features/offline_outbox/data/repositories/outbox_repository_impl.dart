import '../../domain/entities/outbox_entry.dart';
import '../../domain/repositories/outbox_repository.dart';
import '../datasources/outbox_local_ds.dart';
import '../models/outbox_entry_model.dart';

class OutboxRepositoryImpl implements OutboxRepository {
  final OutboxLocalDataSource _local;

  const OutboxRepositoryImpl(this._local);

  @override
  Future<List<OutboxEntry>> loadAll() async {
    final models = await _local.readAll();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<OutboxEntry> enqueue(OutboxEntry draft) async {
    final current = await _local.readAll();
    // Same key means the log was already captured (e.g. a double tap); keep the
    // existing row instead of writing a duplicate the server would reject.
    for (final row in current) {
      if (row.idempotencyKey == draft.idempotencyKey) {
        return row.toEntity();
      }
    }
    await _local.saveAll([OutboxEntryModel.fromEntity(draft), ...current]);
    return draft;
  }

  @override
  Future<void> replaceAll(List<OutboxEntry> entries) async {
    await _local.saveAll(entries.map(OutboxEntryModel.fromEntity).toList());
  }
}
