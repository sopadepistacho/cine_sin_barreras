import '../models/movie.dart';
import '../models/session.dart';
import '../mock/movies_mock.dart';

class MoviesRepository {
  List<Movie> getMovies() => moviesMock;

  List<Session> getSessionsFor(String movieId) =>
      sessionsMock.where((s) => s.movieId == movieId).toList();

  List<Movie> getMoviesWithSubtitles() {
    final ids =
        sessionsMock.where((s) => s.subtitled).map((s) => s.movieId).toSet();
    return moviesMock.where((m) => ids.contains(m.id)).toList();
  }
}