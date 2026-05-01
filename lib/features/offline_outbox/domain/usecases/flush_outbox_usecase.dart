import '../entities/backoff_policy.dart';
import '../entities/outbox_entry.dart';
import '../outbox_sender.dart';
import '../repositories/outbox_repository.dart';

class FlushOutcome {
  final int sent;
  final int retried;
  final int failed;
  final Duration? nextRetryDelay;

  const FlushOutcome({
    this.sent = 0,
    this.retried = 0,
    this.failed = 0,
    this.nextRetryDelay,
  });

  bool get hasPendingRetry => retried > 0;
}

class FlushOutboxUseCase {
  final OutboxRepository _repository;
  final OutboxSender _sender;
  final BackoffPolicy _policy;
  final DateTime Function() _clock;

  FlushOutboxUseCase(
    this._repository,
    this._sender, {
    BackoffPolicy policy = const BackoffPolicy(),
    DateTime Function()? clock,
  })  : _policy = policy,
        _clock = clock ?? DateTime.now;

  Future<FlushOutcome> call() async {
    final entries = await _repository.loadAll();
    if (entries.isEmpty) return const FlushOutcome();

    var sent = 0;
    var retried = 0;
    var failed = 0;
    Duration? nextDelay;
    final updated = <OutboxEntry>[];

    for (final entry in entries) {
      if (!entry.isAwaitingSync) {
        updated.add(entry);
        continue;
      }

      final attemptedAt = _clock();
      if (await _sender.send(entry)) {
        sent++;
        updated.add(entry.copyWith(
          status: OutboxStatus.sent,
          attempt: entry.attempt + 1,
          lastAttemptAt: attemptedAt,
        ));
        continue;
      }

      final nextAttempt = entry.attempt + 1;
      if (_policy.canRetry(nextAttempt)) {
        retried++;
        nextDelay = _policy.delayFor(nextAttempt);
        updated.add(entry.copyWith(
          status: OutboxStatus.pending,
          attempt: nextAttempt,
          lastAttemptAt: attemptedAt,
        ));
      } else {
        failed++;
        updated.add(entry.copyWith(
          status: OutboxStatus.failed,
          attempt: nextAttempt,
          lastAttemptAt: attemptedAt,
        ));
      }
    }

    await _repository.replaceAll(updated);
    return FlushOutcome(
      sent: sent,
      retried: retried,
      failed: failed,
      nextRetryDelay: nextDelay,
    );
  }
}
