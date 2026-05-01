import '../models/outbox_entry_model.dart';

abstract class OutboxLocalDataSource {
  Future<List<OutboxEntryModel>> readAll();
  Future<void> saveAll(List<OutboxEntryModel> entries);
}

class InMemoryOutboxLocalDataSource implements OutboxLocalDataSource {
  List<OutboxEntryModel> _entries = [];

  @override
  Future<List<OutboxEntryModel>> readAll() async => List.unmodifiable(_entries);

  @override
  Future<void> saveAll(List<OutboxEntryModel> entries) async {
    _entries = List.of(entries);
  }
}
