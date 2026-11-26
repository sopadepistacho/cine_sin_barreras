import 'package:go_router/go_router.dart';
import '../features/home/home_screen.dart';
import '../features/billboard/billboard_screen.dart';
import '../features/session_detail/session_detail_screen.dart';
import '../features/seat_map/seat_map_screen.dart';
import '../features/checkout/checkout_screen.dart';
import '../features/confirmation/confirmation_screen.dart';
import '../features/settings/settings_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (_, __) => const HomeScreen()),
    GoRoute(path: '/cartelera', builder: (_, __) => const BillboardScreen()),
    GoRoute(
      path: '/sesion/:movieId',
      builder: (_, state) => SessionDetailScreen(movieId: state.pathParameters['movieId']!),
    ),
    GoRoute(path: '/asientos', builder: (_, __) => const SeatMapScreen()),
    GoRoute(path: '/checkout', builder: (_, __) => const CheckoutScreen()),
    GoRoute(path: '/confirmacion', builder: (_, __) => const ConfirmationScreen()),
    GoRoute(path: '/ajustes', builder: (_, __) => const SettingsScreen()),
  ],
);