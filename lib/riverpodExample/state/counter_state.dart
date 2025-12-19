import 'package:flutter_riverpod/flutter_riverpod.dart';


/// This class manages the state (business logic only)
class CounterNotifier extends Notifier<int> {
  //initial state
  @override
  int build() => 0;

  // Update state
  void increment() {
    state++;
  }
}


// Provider that exposes CounterNotifier and its state
final counterProvider = NotifierProvider<CounterNotifier, int>(
  CounterNotifier.new,
);