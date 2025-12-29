import 'package:auto_route/auto_route.dart';
import 'package:boby_ai_movie_app/core/constants/paths.dart';
import 'package:boby_ai_movie_app/core/routing/router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => RouteType.custom(transitionsBuilder: TransitionsBuilders.noTransition);

  @override
  List<AutoRoute> get routes => <AutoRoute>[
    // Dashboard as initial route
    AutoRoute(page: DashboardRoute.page, path: Paths.root, initial: true),
  ];
}
