import 'dart:async';

import 'package:boby_ai_movie_app/core/dependency/di.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit(preferRelativeImports: true, asExtension: false)
FutureOr<GetIt> configureDependencyInjection() => init(getIt);
