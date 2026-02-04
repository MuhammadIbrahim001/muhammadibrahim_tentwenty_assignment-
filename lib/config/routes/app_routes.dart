import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/movies/presentation/pages/main_wrapper.dart';
import '../../features/movies/domain/entities/movie.dart';
import '../../features/movies/presentation/pages/movie_detail_page.dart';
import '../../features/movies/presentation/pages/select_date_page.dart';
import '../../features/movies/presentation/pages/select_seat_page.dart';
import '../../features/movies/presentation/pages/movies_page.dart';
import '../../features/movies/presentation/pages/placeholders.dart';
import '../../features/movies/presentation/pages/search_page.dart';
import '../../features/movies/presentation/pages/search_results_page.dart';

class AppRoutes {
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'root');
  static final GlobalKey<NavigatorState> _shellNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'shell');

  // GoRouter configuration
  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/watch',
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return MainWrapper(child: child);
        },
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardPage(),
          ),
          GoRoute(
            path: '/watch',
            builder: (context, state) => const MoviesPage(),
            routes: [
              GoRoute(
                path: 'search',
                builder: (context, state) => const SearchPage(),
                routes: [
                  GoRoute(
                    path: 'results',
                    builder: (context, state) {
                      final query = state.uri.queryParameters['query'] ?? '';
                      return SearchResultsPage(query: query);
                    },
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: '/media_library',
            builder: (context, state) => const MediaLibraryPage(),
          ),
          GoRoute(path: '/more', builder: (context, state) => const MorePage()),
        ],
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/movie/:id',
        builder: (context, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
          Movie? movie = state.extra as Movie?;

          // Fallback if accessed via deep-link or reload
          movie ??= Movie(
            id: id,
            title: '',
            overview: '',
            posterPath: '',
            genre: '',
            releaseDate: '',
          );
          return MovieDetailPage(movie: movie);
        },
        routes: [
          GoRoute(
            path: 'tickets',
            builder: (context, state) {
              Movie? movie = state.extra as Movie?;
              if (movie == null) {
                final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
                movie = Movie(
                  id: id,
                  title: '',
                  overview: '',
                  posterPath: '',
                  genre: '',
                  releaseDate: '',
                );
              }
              return SelectDatePage(movie: movie);
            },
            routes: [
              GoRoute(
                path: 'seats',
                builder: (context, state) {
                  Movie? movie = state.extra as Movie?;
                  if (movie == null) {
                    final id =
                        int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
                    movie = Movie(
                      id: id,
                      title: '',
                      overview: '',
                      posterPath: '',
                      genre: '',
                      releaseDate: '',
                    );
                  }
                  return SelectSeatPage(movie: movie);
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
