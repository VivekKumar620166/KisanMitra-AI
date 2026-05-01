import '../entities/outbox_entry.dart';

abstract class OutboxRepository {
  Future<List<OutboxEntry>> loadAll();
  Future<OutboxEntry> enqueue(OutboxEntry draft);
  Future<void> replaceAll(List<OutboxEntry> entries);
}
