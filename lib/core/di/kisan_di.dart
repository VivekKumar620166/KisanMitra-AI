import '../../features/crop_advisor/data/datasources/crop_advisor_local_ds.dart';
import '../../features/crop_advisor/data/datasources/crop_advisor_remote_ds.dart';
import '../../features/crop_advisor/data/repositories/crop_advisor_repository_impl.dart';
import '../../features/crop_advisor/domain/usecases/sync_outbox_reports_usecase.dart';
import '../../features/crop_advisor/presentation/bloc/crop_advisor_bloc.dart';
import '../../features/mandi_rates/data/datasources/mandi_local_ds.dart';
import '../../features/mandi_rates/data/datasources/mandi_remote_ds.dart';
import '../../features/mandi_rates/data/repositories/mandi_repository_impl.dart';
import '../../features/mandi_rates/domain/usecases/get_mandi_rates_usecase.dart';
import '../../features/mandi_rates/presentation/bloc/mandi_bloc.dart';
import '../../features/npk_planner/data/datasources/npk_local_ds.dart';
import '../../features/npk_planner/data/repositories/npk_planner_repository_impl.dart';
import '../../features/npk_planner/domain/usecases/calculate_npk_dose_usecase.dart';
import '../../features/npk_planner/presentation/bloc/npk_planner_bloc.dart';
import '../../features/offline_outbox/data/datasources/dio_outbox_sender.dart';
import '../../features/offline_outbox/data/datasources/outbox_local_ds.dart';
import '../../features/offline_outbox/data/repositories/outbox_repository_impl.dart';
import '../../features/offline_outbox/domain/usecases/enqueue_outbox_item_usecase.dart';
import '../../features/offline_outbox/domain/usecases/flush_outbox_usecase.dart';
import '../../features/offline_outbox/presentation/bloc/outbox_bloc.dart';

class KisanDependencies {
  final CropAdvisorBloc advisorBloc;
  final NpkPlannerBloc npkBloc;
  final MandiBloc mandiBloc;
  final OutboxBloc outboxBloc;

  const KisanDependencies({
    required this.advisorBloc,
    required this.npkBloc,
    required this.mandiBloc,
    required this.outboxBloc,
  });

  factory KisanDependencies.createDefault() {
    final advisorRepo = CropAdvisorRepositoryImpl(
      local: InMemoryCropAdvisorLocalDataSource(),
      remote: GeminiCropAdvisorRemoteDataSource(),
    );
    final npkRepo = NpkPlannerRepositoryImpl(AgronomyStandardLocalDataSource());
    final mandiRepo = MandiRepositoryImpl(
      SeededMandiLocalDataSource(),
      remote: const OfflineFallbackMandiRemoteDataSource(),
    );
    final outboxRepo = OutboxRepositoryImpl(InMemoryOutboxLocalDataSource());

    return KisanDependencies(
      advisorBloc: CropAdvisorBloc(
        repository: advisorRepo,
        syncReports: SyncOutboxReportsUseCase(advisorRepo),
      ),
      npkBloc: NpkPlannerBloc(
        calculate: CalculateNpkDoseUseCase(npkRepo),
      ),
      mandiBloc: MandiBloc(
        getRates: GetMandiRatesUseCase(mandiRepo),
      )..add(const MandiRatesLoaded()),
      outboxBloc: OutboxBloc(
        repository: outboxRepo,
        enqueue: EnqueueOutboxItemUseCase(outboxRepo),
        flush: FlushOutboxUseCase(outboxRepo, DioOutboxSender()),
      ),
    );
  }
}
