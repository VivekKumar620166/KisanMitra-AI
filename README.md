# KisanMitra-AI — Offline Agritech Advisor, NPK/Soil pH & Mandi Rates (Flutter / BLoC)

An offline-first agritech Flutter application built with **Dart, BLoC, and Clean Architecture**, supporting **3 languages (`EN`, `HI`, `PA`)**, offline crop leaf diagnosis outbox, Soil pH fertilizer amendment math, and state-wise APMC Mandi vs MSP tracking.

## Engineering Highlights
- **3 Clean Architecture Features:**
  - `crop_advisor`: Offline leaf inspection outbox with remote sync and `Clear Synced History`.
  - `npk_planner`: Urea/DAP/MOP calculator per acre + **Soil pH Lime/Gypsum amendment** math + Basal/Top-dress Urea split schedule.
  - `mandi_rates`: State & crop filterable APMC mandi quotes with live MSP delta badges (`+`/`-` MSP).
- **Multi-Locale (`EN` / `HI` / `PA`):** Full runtime localization in `lib/core/constants/agri_l10n.dart`.
- **Shared Widgets (`lib/shared/widgets/`):** `AgriCard`, `AgriButton`, `AgriTextField`, `AgriChipStrip`, `AgriMetricRow`, `AgriStatusBadge`.

## Architecture

```mermaid
flowchart TD
    Shell["KisanShellPage (3 Tabs + EN/HI/PA)"] --> Advisor["CropAdvisorBloc"]
    Shell --> NPK["NpkPlannerBloc"]
    Shell --> Mandi["MandiBloc"]
    Advisor --> Repo1["CropAdvisorRepository"]
    NPK --> Repo2["NpkPlannerRepository"]
    Mandi --> Repo3["MandiRepository"]
```

## Verification & CI
```bash
flutter analyze --no-fatal-infos
flutter test
```
- **Test Suite:** `4` unit & BLoC tests passing (`0` failures).
