

// Cubit holds state and emits new states
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<int> {
  // Initial state
  CounterCubit() : super(0);

  void increment() => emit(state + 1);
}