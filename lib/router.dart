import 'package:go_router/go_router.dart';
import 'screens/home_screen.dart';
import 'screens/emergency_form_screen.dart';
import 'screens/live_tracking_map_screen.dart';
import 'screens/request_status_screen.dart';
import 'screens/request_history_screen.dart';
import 'screens/user_profile_screen.dart';
import 'screens/first_aid_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/form',
      builder: (context, state) => const EmergencyFormScreen(),
    ),
    GoRoute(
      path: '/map',
      builder: (context, state) => const LiveTrackingMapScreen(),
    ),
    GoRoute(
      path: '/status',
      builder: (context, state) => const RequestStatusScreen(),
    ),
    GoRoute(
      path: '/history',
      builder: (context, state) => const RequestHistoryScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const UserProfileScreen(),
    ),
    GoRoute(
      path: '/first-aid',
      builder: (context, state) => const FirstAidScreen(),
    ),
  ],
);
