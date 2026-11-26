import '../models/movie.dart';
import '../models/session.dart';

final List<Movie> moviesMock = [
  const Movie(
    id: 'm1',
    title: 'Película Destacada #1',
    posterAsset: 'assets/images/Poster.png',
  ),
  const Movie(
    id: 'm2',
    title: 'Película Destacada #2',
    posterAsset: 'assets/images/Poster.png',
  ),
  const Movie(
    id: 'm3',
    title: 'Película Destacada #3',
    posterAsset: 'assets/images/Poster.png',
  ),
  const Movie(
    id: 'm4',
    title: 'Película Destacada #4',
    posterAsset: 'assets/images/Poster.png',
  ),
  const Movie(
    id: 'm5',
    title: 'Plícula Destacada #5',
    posterAsset: 'assets/images/Poster.png',
  ),
];

final List<Session> sessionsMock = [
  // m1: subtitulada + bucle magnético (2D)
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
  // m1: sin subtítulos, con audiodescripción y 3D con gafas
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
  // m1: subtitulada + bucle (2D)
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

  // m2: subtitulada + audiodescripción + bucle (2D) → la más accesible
  const Session(
    id: 's4',
    movieId: 'm2',
    time: '17:00',
    subtitled: false,
    subtitleLanguage: 'español',
    audioDescription: true,
    magneticLoop: false,
    format: '2D',
    glassesProvided: false,
  ),
  // m2: sin subtítulos, 3D con gafas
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

  // m3: subtitulada en inglés + audiodescripción (2D)
  const Session(
    id: 's6',
    movieId: 'm3',
    time: '15:30',
    subtitled: true,
    subtitleLanguage: 'inglés',
    audioDescription: true,
    magneticLoop: false,
    format: '2D',
    glassesProvided: false,
  ),
  // m3: sin subtítulos, solo bucle magnético
  const Session(
    id: 's7',
    movieId: 'm3',
    time: '20:00',
    subtitled: false,
    subtitleLanguage: '',
    audioDescription: false,
    magneticLoop: true,
    format: '2D',
    glassesProvided: false,
  ),

  // m4: subtitulada + bucle + 3D con gafas (la más completa)
  const Session(
    id: 's8',
    movieId: 'm4',
    time: '21:15',
    subtitled: false,
    subtitleLanguage: 'español',
    audioDescription: true,
    magneticLoop: false,
    format: '3D',
    glassesProvided: false,
  ),
  // m4: sin subtítulos, sin audiodescripción, 2D
  const Session(
    id: 's9',
    movieId: 'm4',
    time: '22:00',
    subtitled: false,
    subtitleLanguage: '',
    audioDescription: true,
    magneticLoop: false,
    format: '2D',
    glassesProvided: false,
  ),

  // m5: subtitulada (2D), sin extras
  const Session(
    id: 's10',
    movieId: 'm5',
    time: '12:00',
    subtitled: true,
    subtitleLanguage: 'español',
    audioDescription: false,
    magneticLoop: false,
    format: '2D',
    glassesProvided: false,
  ),
  // m5: sin subtítulos, con audiodescripción (2D)
  const Session(
    id: 's11',
    movieId: 'm5',
    time: '18:45',
    subtitled: false,
    subtitleLanguage: '',
    audioDescription: true,
    magneticLoop: false,
    format: '2D',
    glassesProvided: false,
  ),
];