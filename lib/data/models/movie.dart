class Movie {
  final String id;
  final String title;
  final String synopsis;
  final String posterAsset;
  final bool hasSubtitlesTrailer;
  const Movie({
    required this.id,
    required this.title,
    required this.synopsis,
    required this.posterAsset,
    this.hasSubtitlesTrailer = true,
  });
}