import 'dart:math';
import '../models/enums.dart';
import '../models/garment.dart';

class MatchResult {
  final double score;
  final List<Garment> items;

  const MatchResult({required this.score, required this.items});
}

class MatchingEngine {
  double _colorHarmony(String? hex1, String? hex2) {
    if (hex1 == null || hex2 == null) return 0.5;
    final hsl1 = _hexToHsl(hex1);
    final hsl2 = _hexToHsl(hex2);

    final neutrals = ['#000000', '#FFFFFF', '#808080', '#1A1A2E', '#6B7280', '#F5F5F5'];
    if (neutrals.contains(hex1.toUpperCase()) || neutrals.contains(hex2.toUpperCase())) {
      return 1.0;
    }

    final diff = (hsl1.hue - hsl2.hue).abs();
    final hueDiff = diff <= 180 ? diff : 360 - diff;

    if (hueDiff <= 15) return 0.9;
    if (hueDiff <= 30) return 0.85;
    if ((hueDiff - 180).abs() <= 20) return 0.8;
    if ((hueDiff - 120).abs() <= 15) return 0.7;
    return 0.3;
  }

  double _occasionMatch(List<OccasionType> itemOccasions, OccasionType? requested) {
    if (requested == null) return 1.0;
    if (itemOccasions.contains(requested)) return 1.0;
    final adjacent = {
      OccasionType.work: [OccasionType.formal],
      OccasionType.formal: [OccasionType.work, OccasionType.party],
      OccasionType.casual: [OccasionType.sport],
      OccasionType.sport: [OccasionType.casual],
      OccasionType.party: [OccasionType.formal],
    };
    if (adjacent[requested]?.any((a) => itemOccasions.contains(a)) == true) return 0.6;
    return 0.0;
  }

  double _seasonMatch(List<SeasonType> itemSeasons, SeasonType? requested) {
    if (requested == null) return 1.0;
    if (itemSeasons.contains(SeasonType.all) || itemSeasons.contains(requested)) return 1.0;
    return 0.0;
  }

  double _moodMatch(List<MoodType> itemMoods, MoodType? requested) {
    if (requested == null) return 0.5;
    if (itemMoods.isEmpty) return 0.5;
    if (itemMoods.contains(requested)) return 1.0;
    return 0.0;
  }

  double _freshness(Garment item) {
    if (item.laundryStatus == LaundryStatus.dirty) return 0.0;
    if (item.lastWornDate == null) return 1.0;
    final daysSinceWorn = DateTime.now().difference(item.lastWornDate!).inDays;
    return min(daysSinceWorn / 30.0, 1.0);
  }

  double scoreOutfit(List<Garment> items, {
    OccasionType? occasion,
    SeasonType? season,
    MoodType? mood,
  }) {
    if (items.isEmpty) return 0.0;

    double colorScore = 0.0;
    int colorPairs = 0;
    for (int i = 0; i < items.length; i++) {
      for (int j = i + 1; j < items.length; j++) {
        colorScore += _colorHarmony(items[i].colorHex, items[j].colorHex);
        colorPairs++;
      }
    }
    colorScore = colorPairs > 0 ? colorScore / colorPairs : 0.5;

    double occasionScore = 0.0;
    for (final item in items) {
      occasionScore += _occasionMatch(item.occasions, occasion);
    }
    occasionScore /= items.length;

    double seasonScore = 0.0;
    for (final item in items) {
      seasonScore += _seasonMatch(item.seasons, season);
    }
    seasonScore /= items.length;

    double moodScore = 0.0;
    for (final item in items) {
      moodScore += _moodMatch(item.moodTags, mood);
    }
    moodScore /= items.length;

    double freshnessScore = 0.0;
    for (final item in items) {
      freshnessScore += _freshness(item);
    }
    freshnessScore /= items.length;

    return colorScore * 40 + occasionScore * 25 + seasonScore * 15 + moodScore * 10 + freshnessScore * 10;
  }

  List<MatchResult> findBestOutfits({
    required List<Garment> allItems,
    Garment? hero,
    OccasionType? occasion,
    SeasonType? season,
    MoodType? mood,
    int maxResults = 3,
  }) {
    final available = allItems.where((g) =>
      !g.isArchived && g.laundryStatus != LaundryStatus.dirty
    ).toList();

    final tops = available.where((g) => g.category == GarmentCategory.top).toList();
    final bottoms = available.where((g) => g.category == GarmentCategory.bottom).toList();
    final shoes = available.where((g) => g.category == GarmentCategory.shoe).toList();
    final dresses = available.where((g) => g.category == GarmentCategory.dress).toList();

    if (hero != null) {
      return _findWithHero(hero, tops, bottoms, shoes, dresses, occasion, season, mood, maxResults);
    }

    List<MatchResult> results = [];

    for (final top in tops) {
      for (final bottom in bottoms) {
        for (final shoe in shoes) {
          final items = [top, bottom, shoe];
          final score = scoreOutfit(items, occasion: occasion, season: season, mood: mood);
          results.add(MatchResult(score: score, items: items));
        }
      }
    }

    for (final dress in dresses) {
      for (final shoe in shoes) {
        final items = [dress, shoe];
        final score = scoreOutfit(items, occasion: occasion, season: season, mood: mood);
        results.add(MatchResult(score: score, items: items));
      }
    }

    results.sort((a, b) => b.score.compareTo(a.score));
    return results.take(maxResults).toList();
  }

  List<MatchResult> _findWithHero(
    Garment hero,
    List<Garment> tops,
    List<Garment> bottoms,
    List<Garment> shoes,
    List<Garment> dresses,
    OccasionType? occasion,
    SeasonType? season,
    MoodType? mood,
    int maxResults,
  ) {
    List<MatchResult> results = [];

    if (hero.category == GarmentCategory.dress) {
      for (final shoe in shoes) {
        final items = [hero, shoe];
        final score = scoreOutfit(items, occasion: occasion, season: season, mood: mood);
        results.add(MatchResult(score: score, items: items));
      }
    } else if (hero.category == GarmentCategory.top || hero.category == GarmentCategory.outerwear) {
      for (final bottom in bottoms) {
        for (final shoe in shoes) {
          final items = [hero, bottom, shoe];
          final score = scoreOutfit(items, occasion: occasion, season: season, mood: mood);
          results.add(MatchResult(score: score, items: items));
        }
      }
    } else if (hero.category == GarmentCategory.bottom) {
      for (final top in tops) {
        for (final shoe in shoes) {
          final items = [top, hero, shoe];
          final score = scoreOutfit(items, occasion: occasion, season: season, mood: mood);
          results.add(MatchResult(score: score, items: items));
        }
      }
    } else if (hero.category == GarmentCategory.shoe) {
      for (final top in tops) {
        for (final bottom in bottoms) {
          final items = [top, bottom, hero];
          final score = scoreOutfit(items, occasion: occasion, season: season, mood: mood);
          results.add(MatchResult(score: score, items: items));
        }
      }
    }

    results.sort((a, b) => b.score.compareTo(a.score));
    return results.take(maxResults).toList();
  }

  _HSL _hexToHsl(String hex) {
    hex = hex.replaceAll('#', '');
    if (hex.length == 3) hex = hex.split('').map((c) => '$c$c').join();
    final r = int.parse(hex.substring(0, 2), radix: 16) / 255;
    final g = int.parse(hex.substring(2, 4), radix: 16) / 255;
    final b = int.parse(hex.substring(4, 6), radix: 16) / 255;

    final maxC = max(r, max(g, b));
    final minC = min(r, min(g, b));
    final delta = maxC - minC;

    double hue = 0;
    if (delta != 0) {
      if (maxC == r) {
        hue = 60 * (((g - b) / delta) % 6);
      } else if (maxC == g) {
        hue = 60 * (((b - r) / delta) + 2);
      } else {
        hue = 60 * (((r - g) / delta) + 4);
      }
    }
    if (hue < 0) hue += 360;

    return _HSL(hue: hue);
  }
}

class _HSL {
  final double hue;
  const _HSL({required this.hue});
}
