import 'package:hydrated_bloc/hydrated_bloc.dart';

/// Base class for all hydrated cubits
/// Provides safe emit functionality for cubits that need persistence
abstract class BaseHydratedCubit<State> extends HydratedCubit<State> {
  BaseHydratedCubit(super.state);

  /// Safe emit method - cubit closed check
  @override
  void emit(State state) {
    if (!isClosed) {
      super.emit(state);
    }
  }

  /// Force emit even if closed (use with caution)
  void forceEmit(State state) {
    super.emit(state);
  }
}
