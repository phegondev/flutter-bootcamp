// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';




// // Cubit holds state and emits new states
// class CounterCubit extends Cubit<int> {
//   // Initial state
//   CounterCubit() : super(0);

//   void increment() => emit(state + 1);
// }



// // Stateless because state is external
// class CounterBlocPage extends StatelessWidget {
//   const CounterBlocPage({super.key});


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(

//       appBar: AppBar(
//         title: Text('BloC Counter Example'),
//         backgroundColor: Colors.black,
//         foregroundColor: Colors.white,
//       ),
//       body: Center(
//         // BlocBuilder rebuilds UI when state changes
//         child: BlocBuilder<CounterCubit, int>(
//           builder: (context, count){
//             return Text(
//               'Count: $count',
//               style: TextStyle(fontSize:  24),
//             );
//           }),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: ()=> context.read<CounterCubit>().increment(),
//         child: Icon(Icons.add),
//         ),

//     );
//   }
// }
