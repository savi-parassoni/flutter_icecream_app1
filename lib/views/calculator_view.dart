import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CalculatorView extends StatefulWidget {
  const CalculatorView({super.key});

  @override
  State<CalculatorView> createState() => _CalculatorViewState();
}

class _CalculatorViewState extends State<CalculatorView> {
  int x = 0;
  int y = 0;
  num z = 0;

  final fistController = TextEditingController();
  final secondController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fistController.text = x.toString();
    secondController.text = y.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CalculatorInput(hint: 'Enter First value', controller: fistController),
        CalculatorInput(
          hint: 'Enter Second value',
          controller: secondController,
        ),
        Text(z.toString(), style: TextStyle(fontSize: 50)),
        Spacer(),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    z =
                        num.tryParse(fistController.text)! +
                        num.tryParse(secondController.text)!;
                  });
                },
                child: Icon(CupertinoIcons.add, color: Colors.white),
                backgroundColor: Colors.deepOrange,
              ),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    z =
                        num.tryParse(fistController.text)! -
                        num.tryParse(secondController.text)!;
                  });
                },
                child: Icon(CupertinoIcons.minus, color: Colors.white),
                backgroundColor: Colors.deepOrange,
              ),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    z =
                        num.tryParse(fistController.text)! *
                        num.tryParse(secondController.text)!;
                  });
                },
                child: Icon(CupertinoIcons.multiply, color: Colors.white),
                backgroundColor: Colors.deepOrange,
              ),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    z =
                        num.tryParse(fistController.text)! /
                        num.tryParse(secondController.text)!;
                  });
                },
                child: Icon(CupertinoIcons.divide, color: Colors.white),
                backgroundColor: Colors.deepOrange,
              ),
            ],
          ),
        ),
        FloatingActionButton(
          onPressed: () {
            setState(() {
              x = 0;
              y = 0;
              z = 0;
              fistController.clear();
              secondController.clear();
            });
          },
          child: Text('Clear'),
        ),
      ],
    );
  }
}

class CalculatorInput extends StatelessWidget {
  const CalculatorInput({
    super.key,
    this.hint = 'Enter a number',
    required this.controller,
  });
  final String? hint;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(30, 0, 30, 20),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        autofocus: true,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black, width: 3.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black, width: 3.0),
          ),
          hintText: hint,
          hintStyle: TextStyle(color: Colors.black),
        ),
      ),
    );
  }
}
