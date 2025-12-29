import 'package:flutter_bloc/flutter_bloc.dart';

/// Tüm cubit'ler için ortak base sınıf
/// "Cannot emit new states after calling close" hatasını önlemek için safeEmit methodunu sağlar
abstract class BaseCubit<State> extends Cubit<State> {
  BaseCubit(super.initialState);

  /// Güvenli emit methodu - cubit kapalıysa emit yapmaz
  @override
  void emit(State state) {
    if (!isClosed) {
      super.emit(state);
    }
  }

  /// Eski emit methodunu kullanmak isteyenler için
  void forceEmit(State state) {
    super.emit(state);
  }
}
