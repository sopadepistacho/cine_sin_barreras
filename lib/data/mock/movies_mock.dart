import '../models/movie.dart';
import '../models/session.dart';

final List<Movie> moviesMock = [
  const Movie(
    id: 'm1',
    title: 'Película Destacada #1',
    synopsis: 'Una historia emocionante sobre superación y amistad.',
    posterAsset: 'assets/images/peliculas/p1.png',
  ),
  const Movie(
    id: 'm2',
    title: 'Película Destacada #2',
    synopsis: 'Aventura espacial con efectos visuales innovadores.',
    posterAsset: 'assets/images/peliculas/p2.png',
  ),
];

final List<Session> sessionsMock = [
  const Session(
    id: 's1',
    movieId: 'm1',
    time: '16:00',
    subtitled: true,
    subtitleLanguage: 'español',
    audioDescription: false,
    magneticLoop: true,
    format: '2D',
    glassesProvided: false,
  ),
  const Session(
    id: 's2',
    movieId: 'm1',
    time: '18:15',
    subtitled: false,
    subtitleLanguage: '',
    audioDescription: true,
    magneticLoop: false,
    format: '3D',
    glassesProvided: true,
  ),
  const Session(
    id: 's3',
    movieId: 'm1',
    time: '14:00',
    subtitled: true,
    subtitleLanguage: 'español',
    audioDescription: false,
    magneticLoop: true,
    format: '2D',
    glassesProvided: false,
  ),
  const Session(
    id: 's4',
    movieId: 'm2',
    time: '17:00',
    subtitled: true,
    subtitleLanguage: 'español',
    audioDescription: true,
    magneticLoop: true,
    format: '2D',
    glassesProvided: false,
  ),
  const Session(
    id: 's5',
    movieId: 'm2',
    time: '19:30',
    subtitled: false,
    subtitleLanguage: '',
    audioDescription: false,
    magneticLoop: false,
    format: '3D',
    glassesProvided: true,
  ),
];