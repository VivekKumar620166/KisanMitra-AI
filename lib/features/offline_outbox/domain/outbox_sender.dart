import 'entities/outbox_entry.dart';

abstract class OutboxSender {
  Future<bool> send(OutboxEntry entry);
}
