import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  TextEditingController _KilogramsController = TextEditingController();
  TextEditingController _poundsController = TextEditingController();

  double Kilograms  = 0;
  double pounds  = 0;


  void calculate(){
    Kilograms = double.tryParse(_KilogramsController.text ) ?? 0;
    pounds  = double.tryParse(_poundsController.text) ?? 0;

    print("ปอนด์ = $pounds");

    setState(() {
      Kilograms = pounds* 0.4536;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('คำนวนสูตรแปลงปอนด์เป็นกิโลกรัม'),
            Text("ปอนด์ = $Kilograms กิโลกรัม "),
            TextField(
              controller: _poundsController,
              decoration: InputDecoration(
                  labelText: "ปอนด์ ",
                  icon: Icon(Icons.widgets,)
              ),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white
              ),
                onPressed: () => calculate(),
                child: Text("แปลง"),

            )
          ],
        ),
      ),
    );
  }
}
