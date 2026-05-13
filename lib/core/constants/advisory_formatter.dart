import 'agri_l10n.dart';
import 'advisory_keys.dart';

class AdvisoryCatalog {
  AdvisoryCatalog._();

  static const Map<String, Map<AgriLocale, String>> _entries = {
    AdvisoryKeys.weatherHeavyRain: {
      AgriLocale.en:
          'Heavy rain expected within 24h. Hold urea top-dressing and open field drains.',
      AgriLocale.hi:
          '24 घंटे में भारी बारिश संभव। यूरिया टॉप-ड्रेसिंग रोकें और खेत की जल निकासी खोलें।',
      AgriLocale.pa:
          '24 ਘੰਟਿਆਂ ਵਿੱਚ ਭਾਰੀ ਮੀਂਹ ਸੰਭਵ। ਯੂਰੀਆ ਟਾਪ-ਡ੍ਰੈਸਿੰਗ ਰੋਕੋ ਅਤੇ ਖੇਤ ਦੀ ਨਿਕਾਸੀ ਖੋਲ੍ਹੋ।',
    },
    AdvisoryKeys.weatherHeatwave: {
      AgriLocale.en:
          'Heatwave alert for {crop}. Irrigate in the early morning and avoid mid-day spraying.',
      AgriLocale.hi:
          '{crop} के लिए लू का अलर्ट। सुबह जल्दी सिंचाई करें और दोपहर में छिड़काव न करें।',
      AgriLocale.pa:
          '{crop} ਲਈ ਗਰਮੀ ਦੀ ਲਹਿਰ ਦਾ ਅਲਰਟ। ਸਵੇਰੇ ਸਿੰਚਾਈ ਕਰੋ ਅਤੇ ਦੁਪਹਿਰ ਛਿੜਕਾਅ ਨਾ ਕਰੋ।',
    },
    AdvisoryKeys.weatherGeneric: {
      AgriLocale.en:
          'Weather advisory for {crop}: check the local forecast before field operations.',
      AgriLocale.hi:
          '{crop} के लिए मौसम सलाह: खेत के काम से पहले स्थानीय पूर्वानुमान देखें।',
      AgriLocale.pa:
          '{crop} ਲਈ ਮੌਸਮ ਸਲਾਹ: ਖੇਤ ਦੇ ਕੰਮ ਤੋਂ ਪਹਿਲਾਂ ਸਥਾਨਕ ਪੂਰਵ-ਅਨੁਮਾਨ ਵੇਖੋ।',
    },
    AdvisoryKeys.pestLeafRust: {
      AgriLocale.en:
          'Leaf rust spotted on {crop}. Spray copper oxychloride in dry evening hours.',
      AgriLocale.hi:
          '{crop} पर पत्ती रतुआ दिखा। सूखे शाम के समय कॉपर ऑक्सीक्लोराइड का छिड़काव करें।',
      AgriLocale.pa:
          '{crop} ਉੱਤੇ ਪੱਤਾ ਰਤੂਆ ਦਿਖਿਆ। ਸੁੱਕੀ ਸ਼ਾਮ ਨੂੰ ਕਾਪਰ ਆਕਸੀਕਲੋਰਾਈਡ ਛਿੜਕੋ।',
    },
    AdvisoryKeys.pestBollworm: {
      AgriLocale.en:
          'Bollworm activity rising in {crop}. Install pheromone traps and scout twice a week.',
      AgriLocale.hi:
          '{crop} में सुंडी (Bollworm) बढ़ रही है। फेरोमोन ट्रैप लगाएं और सप्ताह में दो बार निरीक्षण करें।',
      AgriLocale.pa:
          '{crop} ਵਿੱਚ ਸੁੰਡੀ (Bollworm) ਵੱਧ ਰਹੀ ਹੈ। ਫੇਰੋਮੋਨ ਟ੍ਰੈਪ ਲਗਾਓ ਅਤੇ ਹਫ਼ਤੇ ਵਿੱਚ ਦੋ ਵਾਰ ਜਾਂਚ ਕਰੋ।',
    },
    AdvisoryKeys.pestGeneric: {
      AgriLocale.en:
          'Pest pressure reported on {crop}. Inspect the underside of leaves and act early.',
      AgriLocale.hi:
          '{crop} पर कीट का दबाव है। पत्तों के नीचे की जांच करें और समय रहते कार्रवाई करें।',
      AgriLocale.pa:
          '{crop} ਉੱਤੇ ਕੀੜੇ ਦਾ ਦਬਾਅ ਹੈ। ਪੱਤਿਆਂ ਦੇ ਹੇਠਾਂ ਜਾਂਚ ਕਰੋ ਅਤੇ ਸਮੇਂ ਸਿਰ ਕਦਮ ਚੁੱਕੋ।',
    },
    AdvisoryKeys.unknown: {
      AgriLocale.en: 'Advisory unavailable right now. Please retry once back online.',
      AgriLocale.hi: 'सलाह अभी उपलब्ध नहीं है। ऑनलाइन होकर दोबारा प्रयास करें।',
      AgriLocale.pa: 'ਸਲਾਹ ਅਜੇ ਉਪਲਬਧ ਨਹੀਂ। ਆਨਲਾਈਨ ਹੋ ਕੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।',
    },
  };

  static String? resolve(String key, AgriLocale locale) {
    final byLocale = _entries[key];
    if (byLocale == null) return null;
    return byLocale[locale] ?? byLocale[AgriLocale.en];
  }
}

class AdvisoryFormatter {
  final AgriL10n l10n;

  const AdvisoryFormatter(this.l10n);

  AgriLocale get locale => l10n.locale;

  /// Falls back to the topic default and finally to a generic line, so a new
  /// server alert key never renders an empty banner in the field.
  String format(
    AdvisoryTopic topic,
    String key, {
    Map<String, String> args = const {},
  }) {
    final text = AdvisoryCatalog.resolve(key, locale) ??
        AdvisoryCatalog.resolve(topic.fallbackKey, locale) ??
        AdvisoryCatalog.resolve(AdvisoryKeys.unknown, locale)!;
    return _interpolate(text, args);
  }

  String _interpolate(String template, Map<String, String> args) {
    var resolved = template;
    for (final entry in args.entries) {
      resolved = resolved.replaceAll('{${entry.key}}', entry.value);
    }
    return resolved;
  }
}
