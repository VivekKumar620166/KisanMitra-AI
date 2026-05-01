import '../../domain/entities/outbox_entry.dart';

class OutboxEntryModel {
  final String idempotencyKey;
  final SyncKind kind;
  final String payloadJson;
  final OutboxStatus status;
  final int attempt;
  final DateTime createdAt;
  final DateTime? lastAttemptAt;

  const OutboxEntryModel({
    required this.idempotencyKey,
    required this.kind,
    required this.payloadJson,
    required this.status,
    required this.attempt,
    required this.createdAt,
    this.lastAttemptAt,
  });

  factory OutboxEntryModel.fromEntity(OutboxEntry e) => OutboxEntryModel(
        idempotencyKey: e.idempotencyKey,
        kind: e.kind,
        payloadJson: e.payloadJson,
        status: e.status,
        attempt: e.attempt,
        createdAt: e.createdAt,
        lastAttemptAt: e.lastAttemptAt,
      );

  OutboxEntry toEntity() => OutboxEntry(
        idempotencyKey: idempotencyKey,
        kind: kind,
        payloadJson: payloadJson,
        status: status,
        attempt: attempt,
        createdAt: createdAt,
        lastAttemptAt: lastAttemptAt,
      );
}
