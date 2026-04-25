import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: CounterApp()));
}

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Counter App')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Counter Value'),
            Text(
              '$count',
              style: TextStyle(fontSize: 30),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  count++;
                });
              },
              child: Text('Increase'),
            ),

            SizedBox(height: 20),

            ElevatedButton(
                onPressed: {
                  setState(() {
                    count==0;
                  });
                },
                child: Text("Decrease"),
            ),
          ],
        ),
      ),
    );
  }
}