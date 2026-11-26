import 'package:blocc/cubit/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum CounterType { a, b, c }

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterState(0, 0, 0));

  void increment(CounterType type) {
    emit(
      IcnrementCounter(
        type == CounterType.a ? state.counterA + 1 : state.counterA,
        type == CounterType.b ? state.counterB + 1 : state.counterB,
        type == CounterType.c ? state.counterC + 1 : state.counterC,
      ),
    );
  }

  void decrement(CounterType type) {
    emit(
      DecrementCounter(
        type == CounterType.a ? state.counterA - 1 : state.counterA,
        type == CounterType.b ? state.counterB - 1 : state.counterB,
        type == CounterType.c ? state.counterC - 1 : state.counterC,
      ),
    );
  }
}
