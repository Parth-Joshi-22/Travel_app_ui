import 'package:material_ui/material_ui.dart';

enum TripCategory {
  all('All', Icons.explore_outlined),
  coastal('Coastal', Icons.waves_rounded),
  mountain('Mountain', Icons.terrain_rounded),
  culture('Culture', Icons.temple_buddhist_outlined),
  culinary('Culinary', Icons.restaurant_outlined);

  const TripCategory(this.label, this.icon);

  final String label;
  final IconData icon;
}

class Destination {
  const Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.tagline,
    required this.description,
    required this.category,
    required this.rating,
    required this.reviewsCount,
    required this.priceUsd,
    required this.days,
    required this.bestSeason,
    required this.avgTempC,
    required this.imageUrl,
    required this.gradient,
    required this.highlights,
    this.isFeatured = false,
  });

  final String id;
  final String name;
  final String country;
  final String tagline;
  final String description;
  final TripCategory category;
  final double rating;
  final int reviewsCount;
  final int priceUsd;
  final int days;
  final String bestSeason;
  final int avgTempC;
  final String imageUrl;
  final List<Color> gradient;
  final List<String> highlights;
  final bool isFeatured;

  String get formattedPrice {
    final raw = priceUsd.toString();
    final buf = StringBuffer();
    for (var i = 0; i < raw.length; i++) {
      final fromEnd = raw.length - i;
      if (i > 0 && fromEnd % 3 == 0) buf.write(',');
      buf.write(raw[i]);
    }
    return '\$$buf';
  }
}
