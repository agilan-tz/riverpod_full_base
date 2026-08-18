import 'package:go_router/go_router.dart';
import 'package:riverpod_mvvm/app/router/route_name.dart';
import 'package:riverpod_mvvm/features/users/presentation/screens/users_screen.dart';
import '../../features/home/presentation /screens/home_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RouteName.users,
  routes: [
    /// Home screen
    GoRoute(
      path: RouteName.home,
      name: RouteName.home,
      builder: (context, state) => const HomeScreen(),
    ),
    /// Users screen (Feature-First Clean Architecture + Riverpod)
    GoRoute(
      path: RouteName.users,
      name: RouteName.users,
      builder: (context, state) => const UsersScreen(),
    ),
  ],
);
