import 'package:brain_forge/core/router/app_page_transitions.dart';
import 'package:brain_forge/lib/features/character/presentation/character_screen.dart';
import 'package:brain_forge/lib/features/home/presnetation/home_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AppRouter {
  AppRouter();

  final GoRouter _router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: HomeScreen.path,
        name: HomeScreen.name,
        pageBuilder: (context, state) => AppPageTransitions.fadeTransition(child: const HomeScreen()),
      ),
      GoRoute(
        path: CharacterScreen.path,
        name: CharacterScreen.name,
        pageBuilder: (context, state) =>
            AppPageTransitions.fadeTransition(child: CharacterScreen(id: state.extra as int)),
      ),
    ],
  );

  GoRouter config() => _router;
}
