import 'package:flutter/material.dart';

class CounterPageExample extends StatefulWidget {
  const CounterPageExample({super.key});

  @override
  State<CounterPageExample> createState() => _CounterPageExampleState();
}

class _CounterPageExampleState extends State<CounterPageExample> {
  int count = 0;

  void increment() {
    setState(() {
      count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SetState Counter Example'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Text('Count:  $count', style: TextStyle(fontSize: 24)),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: increment,
        child: Icon(Icons.add),
      ),
    );
  }
}
