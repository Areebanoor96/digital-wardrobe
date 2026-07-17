import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/garment.dart';
import '../../../models/enums.dart';
import '../../../engine/matching_engine.dart';
import '../../../services/weather_service.dart';
import '../../wardrobe/providers/garment_providers.dart';

class OotdResult {
  final String? condition;
  final double? temp;
  final List<Garment> items;
  final double score;

  OotdResult({this.condition, this.temp, required this.items, required this.score});
}

SeasonType _seasonFromTemp(double? temp) {
  if (temp == null) return SeasonType.all;
  if (temp < 5) return SeasonType.winter;
  if (temp < 15) return SeasonType.autumn;
  if (temp < 25) return SeasonType.spring;
  return SeasonType.summer;
}

OccasionType _occasionFromCond(String? cond) {
  if (cond == null) return OccasionType.casual;
  final c = cond.toLowerCase();
  if (c.contains('rain') || c.contains('snow') || c.contains('drizzle')) return OccasionType.casual;
  if (c.contains('clear') || c.contains('sun')) return OccasionType.casual;
  return OccasionType.casual;
}

final ootdProvider = FutureProvider<OotdResult?>((ref) async {
  final garmentsAsync = ref.watch(garmentsProvider);
  final garments = garmentsAsync.asData?.value ?? [];
  if (garments.isEmpty) return null;

  final weather = await WeatherService().getWeather(lat: 40.7128, lng: -74.0060);
  final engine = MatchingEngine();
  final season = _seasonFromTemp(weather?.temp);
  final occasion = _occasionFromCond(weather?.condition);

  final results = engine.findBestOutfits(
    allItems: garments,
    season: season,
    occasion: occasion,
    maxResults: 1,
  );

  if (results.isEmpty) return null;

  final best = results.first;
  return OotdResult(
    condition: weather?.condition,
    temp: weather?.temp,
    items: best.items,
    score: best.score,
  );
});
