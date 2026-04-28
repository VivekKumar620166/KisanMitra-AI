import 'package:equatable/equatable.dart';

enum SyncKind { farmLog, advisory }

enum OutboxStatus { pending, sent, failed }

class OutboxEntry extends Equatable {
  final String idempotencyKey;
  final SyncKind kind;
  final String payloadJson;
  final OutboxStatus status;
  final int attempt;
  final DateTime createdAt;
  final DateTime? lastAttemptAt;

  const OutboxEntry({
    required this.idempotencyKey,
    required this.kind,
    required this.payloadJson,
    this.status = OutboxStatus.pending,
    this.attempt = 0,
    required this.createdAt,
    this.lastAttemptAt,
  });

  bool get isAwaitingSync => status == OutboxStatus.pending;

  OutboxEntry copyWith({
    OutboxStatus? status,
    int? attempt,
    DateTime? lastAttemptAt,
  }) {
    return OutboxEntry(
      idempotencyKey: idempotencyKey,
      kind: kind,
      payloadJson: payloadJson,
      status: status ?? this.status,
      attempt: attempt ?? this.attempt,
      createdAt: createdAt,
      lastAttemptAt: lastAttemptAt ?? this.lastAttemptAt,
    );
  }

  @override
  List<Object?> get props => [
        idempotencyKey,
        kind,
        payloadJson,
        status,
        attempt,
        createdAt,
        lastAttemptAt,
      ];
}
