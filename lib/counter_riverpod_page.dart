
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

/*
Riverpod 

“Riverpod separates UI and logic completely.
Widgets never mutate state directly.” 
 */


// /// This class manages the state (business logic only)
// class CounterNotifier extends Notifier<int> {
//   //initial state
//   @override
//   int build() => 0;

//   // Update state
//   void increment() {
//     state++;
//   }
// }


// final counterProvider = NotifierProvider<CounterNotifier, int>(
//   CounterNotifier.new,
// );


// class CounterRiverPodPage extends ConsumerWidget {
//   const CounterRiverPodPage({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
    
//     final count = ref.watch(counterProvider);

//         return Scaffold(
//       appBar: AppBar(
//         title: Text('Riverpod Counter Example'),
//         backgroundColor: Colors.cyan,
//       ),
//       body: Center(
//         child: Text('Count:  $count', style: TextStyle(fontSize: 26)),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: (){
//           ref.read(counterProvider.notifier).increment();
//         },
//         child: Icon(Icons.add),
//       ),
//     );
//   }

  

// }
