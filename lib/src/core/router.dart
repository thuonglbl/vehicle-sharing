import 'package:go_router/go_router.dart';
import '../features/home/home_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/vehicle/presentation/vehicle_detail_screen.dart';
import '../features/vehicle/presentation/add_vehicle_screen.dart';

// We will implement screens later, for now placeholders/redirects
final router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/add_vehicle',
      builder: (context, state) => const AddVehicleScreen(),
    ),
    GoRoute(
      path: '/vehicle/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return VehicleDetailScreen(vehicleId: id);
      },
    ),
    // More routes to be added
  ],
);
