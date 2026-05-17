import 'package:flutter_test/flutter_test.dart';
import 'package:kisanmitra_ai/features/offline_outbox/data/datasources/outbox_local_ds.dart';
import 'package:kisanmitra_ai/features/offline_outbox/data/repositories/outbox_repository_impl.dart';
import 'package:kisanmitra_ai/features/offline_outbox/domain/entities/backoff_policy.dart';
import 'package:kisanmitra_ai/features/offline_outbox/domain/entities/outbox_entry.dart';
import 'package:kisanmitra_ai/features/offline_outbox/domain/outbox_sender.dart';
import 'package:kisanmitra_ai/features/offline_outbox/domain/usecases/enqueue_outbox_item_usecase.dart';
import 'package:kisanmitra_ai/features/offline_outbox/domain/usecases/flush_outbox_usecase.dart';

class _StubSender implements OutboxSender {
  _StubSender(this.result);

  final bool result;
  int calls = 0;

  @override
  Future<bool> send(OutboxEntry entry) async {
    calls++;
    return result;
  }
}

void main() {
  test('doubles the delay and clamps it at the cap for long offline stretches', () {
    const policy = BackoffPolicy();

    expect(policy.delayFor(1), const Duration(seconds: 5));
    expect(policy.delayFor(3), const Duration(seconds: 20));
    expect(policy.delayFor(30), const Duration(minutes: 10));

    expect(policy.canRetry(4), isTrue);
    expect(policy.canRetry(5), isFalse);
  });

  test('keeps a single row per idempotency key', () async {
    final repo = OutboxRepositoryImpl(InMemoryOutboxLocalDataSource());
    final enqueue =
        EnqueueOutboxItemUseCase(repo, clock: () => DateTime(2026, 12, 7, 9));

    await enqueue(
      kind: SyncKind.farmLog,
      fields: {'crop': 'wheat', 'note': 'sowing done'},
      idempotencyKey: 'log-1001',
    );
    await enqueue(
      kind: SyncKind.farmLog,
      fields: {'crop': 'wheat', 'note': 'sowing done'},
      idempotencyKey: 'log-1001',
    );

    final rows = await repo.loadAll();
    expect(rows.length, 1);
    expect(rows.single.status, OutboxStatus.pending);
  });

  test('marks a queued log sent once the sender accepts it', () async {
    final repo = OutboxRepositoryImpl(InMemoryOutboxLocalDataSource());
    final enqueue =
        EnqueueOutboxItemUseCase(repo, clock: () => DateTime(2026, 12, 7));
    await enqueue(
      kind: SyncKind.advisory,
      fields: {'text': 'avoid spraying today'},
      idempotencyKey: 'adv-1',
    );

    final outcome = await FlushOutboxUseCase(repo, _StubSender(true))();

    expect(outcome.sent, 1);
    expect(outcome.failed, 0);
    expect((await repo.loadAll()).single.status, OutboxStatus.sent);
  });

  test('gives up on a log after the retry cap is reached', () async {
    final repo = OutboxRepositoryImpl(InMemoryOutboxLocalDataSource());
    final enqueue =
        EnqueueOutboxItemUseCase(repo, clock: () => DateTime(2026, 12, 7));
    await enqueue(
      kind: SyncKind.farmLog,
      fields: {'crop': 'paddy'},
      idempotencyKey: 'log-fail',
    );

    final flush = FlushOutboxUseCase(repo, _StubSender(false));

    final first = await flush();
    expect(first.retried, 1);
    expect((await repo.loadAll()).single.status, OutboxStatus.pending);

    for (var i = 0; i < 4; i++) {
      await flush();
    }

    final row = (await repo.loadAll()).single;
    expect(row.status, OutboxStatus.failed);
    expect(row.attempt, 5);
  });
}
