enum AdvisoryTopic {
  weather,
  pest;

  /// Used when a specific alert key is missing so the UI still shows something
  /// relevant to the topic instead of an empty banner.
  String get fallbackKey => switch (this) {
        AdvisoryTopic.weather => AdvisoryKeys.weatherGeneric,
        AdvisoryTopic.pest => AdvisoryKeys.pestGeneric,
      };
}

class AdvisoryKeys {
  AdvisoryKeys._();

  static const String weatherHeavyRain = 'weather.heavy_rain';
  static const String weatherHeatwave = 'weather.heatwave';
  static const String weatherGeneric = 'weather.generic';

  static const String pestLeafRust = 'pest.leaf_rust';
  static const String pestBollworm = 'pest.bollworm';
  static const String pestGeneric = 'pest.generic';

  static const String unknown = 'advisory.unknown';
}
