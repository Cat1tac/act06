import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  // set counter value
  int _counter = 0;

  void incrementCounter() {
    if (_counter < 100){
      setState(() => _counter++);
      //saveData(_counter);
    }
  }
  void decrementCounter() {
    if (_counter > 0){
      setState(() => _counter--);
      //saveData(_counter);
    }
  }
  void resetCounter() {
    setState(() => _counter = 0);
    //saveData(_counter);
  }

  Color setColor(){
    if (_counter == 0) return Colors.red;
    if (_counter > 50) return Colors.green;
    return Colors.orangeAccent;
  }

  void setText(){
    if (_counter == 100){

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rocket Launch Controller'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              color: setColor(),
              child: Text(
                _counter != 100 ? '$_counter' : 'LIFTOFF!',
                style: const TextStyle(fontSize: 50.0),
              ),
            ),
          ),
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),
          ElevatedButton(
            onPressed: incrementCounter,
            child: const Text("Ignite")
          ),
          ElevatedButton(
            onPressed: decrementCounter,
            child: const Text("Abort")
          ),
          ElevatedButton(
            onPressed: resetCounter,
            child: const Text("Reset")
          ),
        ],
      ),
    );
  }
}