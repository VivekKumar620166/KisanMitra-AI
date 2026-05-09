import 'dart:math' as math;

const double _earthRadiusKm = 6371.0;

double _toRadians(double degrees) => degrees * math.pi / 180.0;

/// Great-circle distance between two coordinates, close enough for ranking
/// nearby mandis without pulling in a geo package.
double haversineKm(double lat1, double lon1, double lat2, double lon2) {
  final dLat = _toRadians(lat2 - lat1);
  final dLon = _toRadians(lon2 - lon1);
  final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
      math.cos(_toRadians(lat1)) *
          math.cos(_toRadians(lat2)) *
          math.sin(dLon / 2) *
          math.sin(dLon / 2);
  final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  return _earthRadiusKm * c;
}
