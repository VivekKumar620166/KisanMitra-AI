# KisanMitra AI

**Domain 5: AgriTech & Rural Logistics** | Flutter + Offline-First Outbox Queue + Gemini REST Advisor + EN/HI/PA Localization

## Key Features

- **Offline-First Outbox (`KisanBloc`):** Captures crop/leaf symptom inspections locally in queued state even in zero-connectivity rural zones, syncing on demand.
- **Gemini Diagnostic Gateway (`GeminiCropDiagnosticGateway`):** Uses `--dart-define GEMINI_API_KEY` with deterministic agronomy fallback when offline or unconfigured.
- **NPK Fertilizer Dose Engine (`CalculateNpkDoseUseCase`):** Accounts for Phosphorus and Nitrogen overlap between DAP (`18-46-0`), Urea (`46-0-0`), and MOP (`0-0-60`).
- **Multilingual Support (`AgriL10n`):** Switch cleanly between English (`EN`), Hindi (`HI`), and Punjabi (`PA`).

## Verification

```bash
flutter pub get && flutter analyze --no-fatal-infos && flutter test
```
