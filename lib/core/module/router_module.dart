import 'package:boby_ai_movie_app/core/routing/router.dart';
import 'package:injectable/injectable.dart';

@module
abstract class RouterModule {
  @lazySingleton
  AppRouter get appRouter => AppRouter();
}
