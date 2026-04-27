import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kisanmitra_ai/core/constants/agri_l10n.dart';
import 'package:kisanmitra_ai/features/crop_advisor/data/datasources/crop_advisor_local_ds.dart';
import 'package:kisanmitra_ai/features/crop_advisor/data/datasources/crop_advisor_remote_ds.dart';
import 'package:kisanmitra_ai/features/crop_advisor/data/repositories/crop_advisor_repository_impl.dart';
import 'package:kisanmitra_ai/features/crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import 'package:kisanmitra_ai/features/crop_advisor/domain/usecases/sync_outbox_reports_usecase.dart';
import 'package:kisanmitra_ai/features/crop_advisor/presentation/bloc/crop_advisor_bloc.dart';
import 'package:kisanmitra_ai/features/mandi_rates/data/datasources/mandi_local_ds.dart';
import 'package:kisanmitra_ai/features/mandi_rates/data/repositories/mandi_repository_impl.dart';
import 'package:kisanmitra_ai/features/mandi_rates/domain/usecases/get_mandi_rates_usecase.dart';
import 'package:kisanmitra_ai/features/mandi_rates/presentation/bloc/mandi_bloc.dart';
import 'package:kisanmitra_ai/features/npk_planner/data/datasources/npk_local_ds.dart';
import 'package:kisanmitra_ai/features/npk_planner/data/repositories/npk_planner_repository_impl.dart';
import 'package:kisanmitra_ai/features/npk_planner/domain/usecases/calculate_npk_dose_usecase.dart';
import 'package:kisanmitra_ai/features/npk_planner/presentation/bloc/npk_planner_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemoteDs extends Mock implements CropAdvisorRemoteDataSource {}

void main() {
  test('computes NPK dose, soil pH lime/gypsum amendments, and localized strings EN/HI/PA', () {
    final npkRepo = NpkPlannerRepositoryImpl(AgronomyStandardLocalDataSource());
    final npkCalc = CalculateNpkDoseUseCase(npkRepo);
    final neutralDose = npkCalc(crop: CropType.wheat, acres: 2.0, soilPh: 7.0);
    expect(neutralDose.dapKg, closeTo(108.7, 0.2));
    expect(neutralDose.ureaKg, greaterThan(150.0));
    expect(neutralDose.mopKg, closeTo(50.0, 0.2));
    expect(neutralDose.limeKg, 0.0);
    expect(neutralDose.gypsumKg, 0.0);
    expect(neutralDose.basalUreaKg + neutralDose.topDressUreaKg, closeTo(neutralDose.ureaKg, 0.1));

    final acidicDose = npkCalc(crop: CropType.wheat, acres: 1.0, soilPh: 5.2);
    expect(acidicDose.limeKg, greaterThan(100.0));
    final alkalineDose = npkCalc(crop: CropType.wheat, acres: 1.0, soilPh: 8.5);
    expect(alkalineDose.gypsumKg, greaterThan(100.0));

    expect(const AgriL10n(AgriLocale.hi).appTitle, 'किसानमित्र AI');
    expect(const AgriL10n(AgriLocale.pa).tabMandi, 'ਮੰਡੀ ਭਾਅ');
  });

  blocTest<NpkPlannerBloc, NpkPlannerState>(
    'recomputes fertilizer quantities and gypsum amendment on soil pH change',
    build: () => NpkPlannerBloc(
      calculate: CalculateNpkDoseUseCase(NpkPlannerRepositoryImpl(AgronomyStandardLocalDataSource())),
    ),
    act: (bloc) {
      bloc.add(const NpkCropChanged(CropType.paddy));
      bloc.add(const NpkAcresChanged(3.0));
      bloc.add(const NpkSoilPhChanged(8.5));
    },
    verify: (bloc) {
      expect(bloc.state.recommendation.crop, CropType.paddy);
      expect(bloc.state.recommendation.acres, 3.0);
      expect(bloc.state.recommendation.gypsumKg, greaterThan(0));
    },
  );

  blocTest<CropAdvisorBloc, CropAdvisorState>(
    'queues, syncs via remote datasource, and clears synced reports',
    build: () {
      final remote = _MockRemoteDs();
      when(() => remote.analyzeLeafSymptom(crop: CropType.paddy, leafCondition: 'Leaf rust'))
          .thenAnswer((_) async => 'Spray copper oxychloride in dry hours.');
      final repo = CropAdvisorRepositoryImpl(
        local: InMemoryCropAdvisorLocalDataSource(),
        remote: remote,
      );
      return CropAdvisorBloc(
        repository: repo,
        syncReports: SyncOutboxReportsUseCase(repo),
      );
    },
    act: (bloc) async {
      bloc.add(const AdvisorCropSelected(CropType.paddy));
      bloc.add(const QueueLeafInspection('Leaf rust'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      bloc.add(const SyncOutboxRequested());
      await Future<void>.delayed(const Duration(milliseconds: 20));
      bloc.add(const ClearSyncedRequested());
    },
    wait: const Duration(milliseconds: 60),
    verify: (bloc) {
      expect(bloc.state.outbox, isEmpty);
    },
  );

  blocTest<MandiBloc, MandiState>(
    'loads mandi quotes and filters cleanly by state and crop',
    build: () => MandiBloc(
      getRates: GetMandiRatesUseCase(MandiRepositoryImpl(SeededMandiLocalDataSource())),
    ),
    act: (bloc) async {
      bloc.add(const MandiRatesLoaded());
      await Future<void>.delayed(const Duration(milliseconds: 10));
      bloc.add(const MandiStateFilterChanged('Punjab'));
      await Future<void>.delayed(const Duration(milliseconds: 10));
      bloc.add(const MandiCropFilterChanged(CropType.wheat));
    },
    wait: const Duration(milliseconds: 40),
    verify: (bloc) {
      expect(bloc.state.rates.length, 1);
      expect(bloc.state.rates.first.mandiName, 'Khanna APMC');
      expect(bloc.state.rates.first.isAboveMsp, isTrue);
    },
  );
}
