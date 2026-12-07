# KisanMitra-AI — Offline Agritech Advisor, NPK/Soil pH & Mandi Rates (Flutter / BLoC)

An offline-first agritech Flutter application built with **Dart, BLoC, and Clean Architecture**, supporting **3 languages (`EN`, `HI`, `PA`)**, offline crop leaf diagnosis outbox, Soil pH fertilizer amendment math, and state-wise APMC Mandi vs MSP tracking.

## Engineering Highlights
- **4 Clean Architecture Features:**
  - `offline_outbox`: Durable write queue with idempotency keys, capped exponential backoff (`BackoffPolicy`) and Dio transport flush.
  - `crop_advisor`: Offline leaf inspection outbox with remote sync and `Clear Synced History`.
  - `npk_planner`: Urea/DAP/MOP calculator per acre + **Soil pH Lime/Gypsum amendment** math + Basal/Top-dress Urea split schedule.
  - `mandi_rates`: State & crop filterable APMC mandi quotes with stale-while-revalidate caching, trend analysis and live MSP delta badges (`+`/`-` MSP).
- **Multi-Locale (`EN` / `HI` / `PA`):** Full runtime localization in `lib/core/constants/agri_l10n.dart`.
- **Shared Widgets (`lib/shared/widgets/`):** `AgriCard`, `AgriButton`, `AgriTextField`, `AgriChipStrip`, `AgriMetricRow`, `AgriStatusBadge`.

## Architecture

```mermaid
flowchart TD
    Shell["KisanShellPage · EN / HI / PA"] --> Advisor["CropAdvisorBloc"]
    Shell --> NPK["NpkPlannerBloc"]
    Shell --> Mandi["MandiBloc"]

    Advisor --> SyncUC["SyncOutboxReportsUseCase"]
    SyncUC --> Outbox["Offline Outbox<br/>OutboxRepository · BackoffPolicy · DioOutboxSender"]

    NPK --> NpkUC["CalculateNpkDoseUseCase<br/>CalculateSoilDosageUseCase<br/>ConvertFertilizerUnitsUseCase"]
    NpkUC --> NpkRepo["NpkPlannerRepository → NpkLocalDataSource"]

    Mandi --> MandiUC["GetMandiRatesUseCase · AnalyzeMandiTrendUseCase<br/>NearestMandiUseCase · SyncMandiRatesUseCase"]
    MandiUC --> MandiRepo["MandiRepository (Stale-While-Revalidate)"]
    MandiRepo --> MandiCache["MandiCacheDataSource · MandiLocalDataSource · MandiRemoteDataSource"]
```

## Verification & CI
```bash
flutter analyze --no-fatal-infos
flutter test
```
- **Test Suite:** `17` unit & BLoC tests across `5` spec files (`0` failures).
