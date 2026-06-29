import 'package:flutter/material.dart';

void main() {
  runApp(MyCalculator());
}

class MyCalculator extends StatelessWidget {
  const MyCalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Calculator(),
    );
  }
}

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {

  TextEditingController num1 = TextEditingController();
  TextEditingController num2 = TextEditingController();

  double result = 0;

  void calculate(String operation) {
    double a = double.parse(num1.text);
    double b = double.parse(num2.text);

    setState(() {
      if (operation == "+") {
        result = a + b;
      } 
      else if (operation == "-") {
        result = a - b;
      } 
      else if (operation == "*") {
        result = a * b;
      } 
      else if (operation == "/") {
        result = a / b;
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Rabi Calculator"),
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: num1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter first number",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: num2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter second number",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                ElevatedButton(
                  onPressed: (){
                    calculate("+");
                  },
                  child: Text("+"),
                ),

                ElevatedButton(
                  onPressed: (){
                    calculate("-");
                  },
                  child: Text("-"),
                ),

                ElevatedButton(
                  onPressed: (){
                    calculate("*");
                  },
                  child: Text("*"),
                ),

                ElevatedButton(
                  onPressed: (){
                    calculate("/");
                  },
                  child: Text("/"),
                ),

              ],
            ),

            SizedBox(height: 30),

            Text(
              "Result: $result",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            )

          ],
        ),
      ),
    );
  }
}