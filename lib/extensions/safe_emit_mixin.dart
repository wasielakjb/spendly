import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';

mixin SafeEmit<S> on BlocBase<S> {
  @protected
  void emitSafely(S state) {
    if (!isClosed) {
      emit(state);
    } else if (kDebugMode) {
      debugPrint('$runtimeType: Prevented state emit on closed cubit.');
    }
  }
}
