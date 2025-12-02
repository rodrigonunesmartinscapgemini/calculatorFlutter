import 'package:flutter/material.dart';

void main() {
  runApp(Calculator());
}

class MyMovie extends StatelessWidget {
  final String result;

  const MyMovie({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(8.0), child: Text(result));
  }
}

int CreateNumber(List<int> numberToCreate) {
  int result = 0;

  numberToCreate.forEach((number) {
    result = result * 10 + number;
  });

  return result;
}

int AddNumbers(List<int> numbersToAdd) {
  int sum = 0;
  numbersToAdd.forEach((number) {
    sum += number;
  });

  return sum;
}

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  final List<int> number = [];

  final List<int> numbersToAdd = [];

  String sum = "";

  int sumInt = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Super Mega Calculator'),
          centerTitle: true,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                number.add(1);
              },
              child: const Text("1"),
            ),
            TextButton(
              onPressed: () {
                number.add(2);
              },
              child: const Text("2"),
            ),
            TextButton(
              onPressed: () {
                number.add(3);
              },
              child: const Text("3"),
            ),
            TextButton(
              onPressed: () {
                number.add(4);
              },
              child: const Text("4"),
            ),
            TextButton(
              onPressed: () {
                number.add(5);
              },
              child: const Text("5"),
            ),
            TextButton(
              onPressed: () {
                number.add(6);
              },
              child: const Text("6"),
            ),
            TextButton(
              onPressed: () {
                number.add(7);
              },
              child: const Text("7"),
            ),
            TextButton(
              onPressed: () {
                number.add(8);
              },
              child: const Text("8"),
            ),
            TextButton(
              onPressed: () {
                number.add(9);
              },
              child: const Text("9"),
            ),
            TextButton(
              onPressed: () {
                number.add(0);
              },
              child: const Text("0"),
            ),
            TextButton(
              onPressed: () {
                numbersToAdd.add(CreateNumber(number));
                number.clear();
              },
              child: const Text("+"),
            ),
            TextButton(
              onPressed: () {
                numbersToAdd.add(CreateNumber(number));
                setState(() {
                  sumInt = AddNumbers(numbersToAdd);
                });
                numbersToAdd.clear();
                number.clear();
              },
              child: const Text("="),
            ),
            Center(child: Text("Resultado: $sumInt")),
          ],
        ),
      ),
    );
  }
}


// Ao carregar no botao, junta numeros ate carregar no mais.
// Ao carregar no mais, adiciona numero a lista para adicionar
// Ao carregar igual, somar numeros da lista e apresentar resultado