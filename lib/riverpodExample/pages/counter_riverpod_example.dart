import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:state_manage/riverpodExample/state/counter_state.dart';


// ConsumerWidget listens to providers
class CounterRiverPodExample extends ConsumerWidget {
  const CounterRiverPodExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch provider state
    final count = ref.watch(counterProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Riverpod Counter Example new'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Center(
        // UI reacts automatically to state changes
        child: Text('Count:  $count', style: TextStyle(fontSize: 26)),
      ),
      floatingActionButton: FloatingActionButton(
        // Read notifier to call logic
        onPressed: () {
          ref.read(counterProvider.notifier).increment();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
