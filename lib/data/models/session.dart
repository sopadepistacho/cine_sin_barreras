class Session {
  final String id;
  final String movieId;
  final String time;
  final bool subtitled;
  final String subtitleLanguage;
  final bool audioDescription;
  final bool magneticLoop;
  final String format; // 2D / 3D
  final bool glassesProvided;
  const Session({
    required this.id,
    required this.movieId,
    required this.time,
    required this.subtitled,
    required this.subtitleLanguage,
    required this.audioDescription,
    required this.magneticLoop,
    required this.format,
    required this.glassesProvided,
  });
}