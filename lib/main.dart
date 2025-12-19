import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_manage/blocExample/bloc/bloc_cubit.dart';
import 'package:state_manage/blocExample/pages/bloc_page.dart';

void main() {
  // Provide Cubit to widget tree
  runApp(BlocProvider(create: (_) => CounterCubit(), child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'State Management Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: CounterBlocPageExample(),
    );
  }
}
