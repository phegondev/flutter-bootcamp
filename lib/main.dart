import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_manage/providerExample/pages/counter_provider_page.dart';
import 'package:state_manage/providerExample/providers/counter_provider.dart';

void main() {
  
  // ChangeNotifierProvider is placed ABOVE the root widget tree
  //All widgets that listen to CounterProvider must be below ONE ChangeNotifierProvider in the widget tree.
  runApp(
    ChangeNotifierProvider(
      create: (BuildContext context) => CounterProvideService(),
      child: MyApp(),
      ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'State Management Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: CounterProviderPageStructure(),
    );
  }
}
