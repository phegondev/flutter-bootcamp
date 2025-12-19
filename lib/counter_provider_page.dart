// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';



// /*
// Provider
// “State lives outside the widget.
// Widgets listen to the provider and rebuild automatically.” 
// */

// // The ChangeNotifier class holds the state and business logic. This is the buysiness logic
// class CounterProvide extends ChangeNotifier {
//   int count = 0;

//   void increment() {
//     count++;

//     //Notify listening widget to rebuild
//     notifyListeners();
//   }
// }


// // StatelessWidget because state is NOT here anymore
// class CounterProviderPage extends StatelessWidget {
//   const CounterProviderPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Listen to provider state
//     final counter = context.watch<CounterProvide>();

//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Provider Counter Example'),
//         backgroundColor: Colors.green,
//       ),
//       body: Center(
//         // UI rebuilds when notifyListeners() is called
//         child: Text('Count: ${counter.count}', style: TextStyle(fontSize: 30)),
//       ),
//       floatingActionButton: FloatingActionButton(
//         // Call business logic from provider
//         onPressed: counter.increment,
//         child: Icon(Icons.add),
//       ),
//     );
//   }
// }
