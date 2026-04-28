class BackoffPolicy {
  final Duration base;
  final Duration cap;
  final int maxAttempts;

  const BackoffPolicy({
    this.base = const Duration(seconds: 5),
    this.cap = const Duration(minutes: 10),
    this.maxAttempts = 5,
  });

  bool canRetry(int attemptsMade) => attemptsMade < maxAttempts;

  /// Doubles the base delay per attempt and clamps it between [base] and [cap]
  /// so a long offline stretch never pushes the next try past the cap.
  Duration delayFor(int attemptsMade) {
    if (attemptsMade <= 0) return base;
    final doubled = base.inMilliseconds * (1 << (attemptsMade - 1));
    return Duration(
      milliseconds: doubled.clamp(base.inMilliseconds, cap.inMilliseconds),
    );
  }
}
