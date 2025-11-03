import 'package:go_router/go_router.dart';

import '../../features/mainscreen/presentation/views/mainscreen.dart';
import '../../features/splash/presentation/views/splash.dart';


final GoRouter appRouter = GoRouter(
  initialLocation: Splash.routeName,
  routes: [
    /// Splash screen
    GoRoute(
      path: Splash.routeName,
      name: Splash.routeName,
      builder: (context, state) => const Splash(),
    ),

    /// Main screen
    GoRoute(
      path: MainScreen.routeName,
      name: MainScreen.routeName,
      builder: (context, state) => const MainScreen(),
    ),
  ],
);
