import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_manage/providerExample/providers/counter_provider.dart';


// StatelessWidget because state is NOT here anymore
class CounterProviderPageStructure extends StatelessWidget {
  const CounterProviderPageStructure({super.key});

  @override
  Widget build(BuildContext context) {
    // Listen to provider state
    final counter = context.watch<CounterProvideService>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Provider Counter Example'),
        backgroundColor: Colors.yellow,
      ),
      body: Center(
        // UI rebuilds when notifyListeners() is called
        child: Text('Count: ${counter.count}', style: TextStyle(fontSize: 30)),
      ),
      floatingActionButton: FloatingActionButton(
        // Call business logic from provider
        onPressed: counter.increment,
        child: Icon(Icons.add),
      ),
    );
  }
}
