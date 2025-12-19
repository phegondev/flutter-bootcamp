// Stateless because state is external
import 'package:flutter/material.dart';
import '../bloc/bloc_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBlocPageExample extends StatelessWidget {
  const CounterBlocPageExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BloC Counter Example'),
        backgroundColor: Colors.cyan,
        foregroundColor: Colors.black,
      ),
      body: Center(
        // BlocBuilder rebuilds UI when state changes
        child: BlocBuilder<CounterCubit, int>(
          builder: (context, count) {
            return Text('Count: $count', style: TextStyle(fontSize: 24));
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<CounterCubit>().increment(),
        child: Icon(Icons.add),
      ),
    );
  }
}
