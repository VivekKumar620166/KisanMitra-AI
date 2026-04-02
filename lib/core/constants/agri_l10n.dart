import '../../features/crop_advisor/domain/entities/crop_diagnosis_entity.dart';

enum AgriLocale { en, hi, pa }

class AgriL10n {
  final AgriLocale locale;

  const AgriL10n(this.locale);

  String get appTitle => switch (locale) {
        AgriLocale.en => 'KisanMitra AI',
        AgriLocale.hi => 'किसानमित्र AI',
        AgriLocale.pa => 'ਕਿਸਾਨਮਿੱਤਰ AI',
      };

  String get tabAdvisor => switch (locale) {
        AgriLocale.en => 'Crop Advisor',
        AgriLocale.hi => 'फसल सलाह',
        AgriLocale.pa => 'ਫਸਲ ਸਲਾਹ',
      };

  String get tabNpk => switch (locale) {
        AgriLocale.en => 'NPK Calculator',
        AgriLocale.hi => 'NPK कैलकुलेटर',
        AgriLocale.pa => 'NPK ਕੈਲਕੁਲੇਟਰ',
      };

  String get tabMandi => switch (locale) {
        AgriLocale.en => 'Mandi Rates',
        AgriLocale.hi => 'मंडी भाव',
        AgriLocale.pa => 'ਮੰਡੀ ਭਾਅ',
      };

  String get symptomInputHint => switch (locale) {
        AgriLocale.en => 'Describe leaf symptoms (e.g. Yellow leaf tips)',
        AgriLocale.hi => 'पत्ती के लक्षण लिखें',
        AgriLocale.pa => 'ਪੱਤੇ ਦੇ ਲੱਛਣ ਲਿਖੋ',
      };

  String get scanCropCta => switch (locale) {
        AgriLocale.en => 'Queue Leaf Diagnosis',
        AgriLocale.hi => 'फसल पत्ती जांचें',
        AgriLocale.pa => 'ਫਸਲ ਪੱਤਾ ਜਾਂਚ',
      };

  String get syncOutboxCta => switch (locale) {
        AgriLocale.en => 'Sync Queued Reports',
        AgriLocale.hi => 'ऑफ़लाइन रिपोर्ट सिंक करें',
        AgriLocale.pa => 'ਆਫ਼ਲਾਈਨ ਰਿਪੋਰਟ ਸਿੰਕ',
      };

  String get clearSyncedCta => switch (locale) {
        AgriLocale.en => 'Clear Synced History',
        AgriLocale.hi => 'सिंक इतिहास साफ़ करें',
        AgriLocale.pa => 'ਸਿੰਕ ਇਤਿਹਾਸ ਸਾਫ਼ ਕਰੋ',
      };

  String get npkHeading => switch (locale) {
        AgriLocale.en => 'NPK Fertilizer Calculator',
        AgriLocale.hi => 'NPK उर्वरक कैलकुलेटर',
        AgriLocale.pa => 'NPK ਖਾਦ ਕੈਲਕੁਲੇਟਰ',
      };

  String get soilAmendmentHeading => switch (locale) {
        AgriLocale.en => 'Soil pH & Growth Stage Schedule',
        AgriLocale.hi => 'मिट्टी pH और चरण योजना',
        AgriLocale.pa => 'ਮਿੱਟੀ pH ਅਤੇ ਪੜਾਅ ਯੋਜਨਾ',
      };

  String get outboxEmpty => switch (locale) {
        AgriLocale.en => 'No crop inspections queued yet',
        AgriLocale.hi => 'अभी कोई फसल जांच कतार में नहीं है',
        AgriLocale.pa => 'ਅਜੇ ਕੋਈ ਜਾਂਚ ਕਤਾਰ ਵਿੱਚ ਨਹੀਂ',
      };

  String get queuedLocallySummary => switch (locale) {
        AgriLocale.en => 'Queued locally for diagnosis',
        AgriLocale.hi => 'स्थानीय जांच कतार में सहेजा गया',
        AgriLocale.pa => 'ਸਥਾਨਕ ਜਾਂਚ ਕਤਾਰ ਵਿੱਚ ਸੁਰੱਖਿਅਤ',
      };

  String get allStatesFilter => switch (locale) {
        AgriLocale.en => 'All States',
        AgriLocale.hi => 'सभी राज्य',
        AgriLocale.pa => 'ਸਾਰੇ ਰਾਜ',
      };

  String get allCropsFilter => switch (locale) {
        AgriLocale.en => 'All Crops',
        AgriLocale.hi => 'सभी फसलें',
        AgriLocale.pa => 'ਸਾਰੀਆਂ ਫ਼ਸਲਾਂ',
      };

  String get mandiEmpty => switch (locale) {
        AgriLocale.en => 'No mandi quotes match the selected filters',
        AgriLocale.hi => 'चयनित फ़िल्टर के लिए कोई मंडी भाव नहीं मिला',
        AgriLocale.pa => 'ਚੁਣੇ ਫਿਲਟਰ ਲਈ ਕੋਈ ਮੰਡੀ ਭਾਅ ਨਹੀਂ ਮਿਲਿਆ',
      };

  String cropLabel(CropType crop) => switch (locale) {
        AgriLocale.en => crop.name.toUpperCase(),
        AgriLocale.hi => switch (crop) {
            CropType.wheat => 'गेहूं',
            CropType.paddy => 'धान',
            CropType.cotton => 'कपास',
            CropType.maize => 'मक्का',
          },
        AgriLocale.pa => switch (crop) {
            CropType.wheat => 'ਕਣਕ',
            CropType.paddy => 'ਝੋਨਾ',
            CropType.cotton => 'ਨਰਮਾ',
            CropType.maize => 'ਮੱਕੀ',
          },
      };

  String formatAreaHeading(double acres) => '$npkHeading (${acres.toStringAsFixed(1)} ac)';

  String formatSoilPhLabel(double ph) => switch (locale) {
        AgriLocale.en => 'Soil pH: ${ph.toStringAsFixed(1)}',
        AgriLocale.hi => 'मिट्टी pH: ${ph.toStringAsFixed(1)}',
        AgriLocale.pa => 'ਮਿੱਟੀ pH: ${ph.toStringAsFixed(1)}',
      };

  String formatAmendmentAdvice({
    required double limeKg,
    required double gypsumKg,
  }) {
    if (limeKg > 0) {
      return switch (locale) {
        AgriLocale.en => 'Apply Agricultural Lime: ${limeKg.toStringAsFixed(0)} kg',
        AgriLocale.hi => 'चूना (Lime) डालें: ${limeKg.toStringAsFixed(0)} किग्रा',
        AgriLocale.pa => 'ਚੂਨਾ (Lime) ਪਾਓ: ${limeKg.toStringAsFixed(0)} ਕਿਲੋ',
      };
    }
    if (gypsumKg > 0) {
      return switch (locale) {
        AgriLocale.en => 'Apply Gypsum (CaSO4): ${gypsumKg.toStringAsFixed(0)} kg',
        AgriLocale.hi => 'जिप्सम डालें: ${gypsumKg.toStringAsFixed(0)} किग्रा',
        AgriLocale.pa => 'ਜਿਪਸਮ ਪਾਓ: ${gypsumKg.toStringAsFixed(0)} ਕਿਲੋ',
      };
    }
    return switch (locale) {
      AgriLocale.en => 'Neutral Soil pH - No amendment required',
      AgriLocale.hi => 'संतुलित pH - किसी सुधार की आवश्यकता नहीं',
      AgriLocale.pa => 'ਸੰਤੁਲਿਤ pH - ਕੋਈ ਸੁਧਾਰ ਲੋੜੀਂਦਾ ਨਹੀਂ',
    };
  }

  String formatSplitUreaLabel({required double basalKg, required double topDressKg}) =>
      switch (locale) {
        AgriLocale.en => 'Split Urea: ${basalKg.toStringAsFixed(1)} kg basal + ${topDressKg.toStringAsFixed(1)} kg top-dress',
        AgriLocale.hi => 'यूरिया विभाजन: ${basalKg.toStringAsFixed(1)} किग्रा बुवाई + ${topDressKg.toStringAsFixed(1)} किग्रा टॉप-ड्रेस',
        AgriLocale.pa => 'ਯੂਰੀਆ ਵੰਡ: ${basalKg.toStringAsFixed(1)} ਕਿਲੋ ਬਿਜਾਈ + ${topDressKg.toStringAsFixed(1)} ਕਿਲੋ ਟਾਪ-ਡ੍ਰੈਸ',
      };

  String formatNpkSummary({required double ureaKg, required double dapKg, required double mopKg}) =>
      'Urea: $ureaKg kg · DAP: $dapKg kg · MOP: $mopKg kg';

  String formatMandiPrice(double modalPerQuintal) =>
      'INR ${modalPerQuintal.toStringAsFixed(0)} / qt';

  String formatMspDelta(double delta) {
    final sign = delta >= 0 ? '+' : '';
    return switch (locale) {
      AgriLocale.en => 'MSP $sign${delta.toStringAsFixed(0)}',
      AgriLocale.hi => 'MSP $sign${delta.toStringAsFixed(0)}',
      AgriLocale.pa => 'MSP $sign${delta.toStringAsFixed(0)}',
    };
  }

  String formatMandiMeta({required String stateName, required double arrivalsTonnes}) =>
      switch (locale) {
        AgriLocale.en => '$stateName · Arrivals ${arrivalsTonnes.toStringAsFixed(0)}t',
        AgriLocale.hi => '$stateName · आवक ${arrivalsTonnes.toStringAsFixed(0)} टन',
        AgriLocale.pa => '$stateName · ਆਮਦ ${arrivalsTonnes.toStringAsFixed(0)} ਟਨ',
      };
}
