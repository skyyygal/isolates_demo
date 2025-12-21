import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(
                height: 170,
                child: Image.asset('assets/playing-cat.gif', fit: BoxFit.cover),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () async {
                  var total = await complexTask();
                  debugPrint("Result 1: $total");
                },
                child: Text("Task 1"),
              ),
              SizedBox(height: 10),
              ElevatedButton(onPressed: () {}, child: Text("Task 2")),
              SizedBox(height: 10),
              ElevatedButton(onPressed: () {}, child: Text("Task 3")),
            ],
          ),
        ),
      ),
    );
  }
}

Future<double> complexTask() async {
  var total = 0.0;
  for (int i = 0; i < 1000000; i++) {
    total += i;
  }
  return total;
}
