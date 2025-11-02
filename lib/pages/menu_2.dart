import 'package:flutter/material.dart';

class Menu2 extends StatefulWidget {
  const Menu2({super.key});

  @override
  State<Menu2> createState() => _MyCalState();
}

class _MyCalState extends State<Menu2> {
  String display = '0';
  double firstNum = 0;
  double secondNum = 0;
  String operator = '';
  bool newInput = false;

  // ======== FUNGSI LOGIKA KALKULATOR ========

  void inputNumber(String num) {
    setState(() {
      if (newInput || display == '0') {
        display = num;
        newInput = false;
      } else {
        display += num;
      }
    });
  }

  void inputOperator(String op) {
    setState(() {
      firstNum = double.tryParse(display) ?? 0;
      operator = op;
      newInput = true;
    });
  }

  void calculate() {
    setState(() {
      secondNum = double.tryParse(display) ?? 0;
      double result = 0;

      switch (operator) {
        case '+':
          result = firstNum + secondNum;
          break;
        case '-':
          result = firstNum - secondNum;
          break;
        case 'x':
          result = firstNum * secondNum;
          break;
        case '/':
          result = secondNum != 0 ? firstNum / secondNum : 0;
          break;
      }

      display = result.toStringAsFixed(result.truncateToDouble() == result ? 0 : 2);
      operator = '';
      newInput = true;
    });
  }

  void clear() {
    setState(() {
      display = '0';
      firstNum = 0;
      secondNum = 0;
      operator = '';
      newInput = false;
    });
  }

  // ======== STYLE TOMBOL ========
  Widget _buildButton(
    String label, {
    VoidCallback? onPressed,
    Color? color,
    Color? textColor,
  }) {
    return Container(
      margin: const EdgeInsets.all(6),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(70, 70),
          backgroundColor: color ?? Colors.white,
          foregroundColor: textColor ?? Colors.black87,
          shape: const CircleBorder(),
          elevation: 2,
          shadowColor: Colors.grey.shade300,
          textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        onPressed: onPressed,
        child: Text(label),
      ),
    );
  }

  // ======== UI ========
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFF9F3FF), // warna lembut latar belakang
        appBar: AppBar(
          // tambahkan logo/tombol kembali di pojok kiri atas
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          centerTitle: true,
          title: const Text('Kalkulator', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.teal,
        ),
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Tampilan hasil
              Text(
                display,
                style: const TextStyle(
                  fontSize: 44,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 12),

              // Tombol-tombol kalkulator
              Column(
                children: [
                  // ROW 1
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton('7', onPressed: () => inputNumber('7')),
                      _buildButton('8', onPressed: () => inputNumber('8')),
                      _buildButton('9', onPressed: () => inputNumber('9')),
                      _buildButton('/', color: Colors.orangeAccent, onPressed: () => inputOperator('/')),
                    ],
                  ),

                  // ROW 2
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton('4', onPressed: () => inputNumber('4')),
                      _buildButton('5', onPressed: () => inputNumber('5')),
                      _buildButton('6', onPressed: () => inputNumber('6')),
                      _buildButton('x', color: Colors.orangeAccent, onPressed: () => inputOperator('x')),
                    ],
                  ),

                  // ROW 3
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton('1', onPressed: () => inputNumber('1')),
                      _buildButton('2', onPressed: () => inputNumber('2')),
                      _buildButton('3', onPressed: () => inputNumber('3')),
                      _buildButton('-', color: Colors.orangeAccent, onPressed: () => inputOperator('-')),
                    ],
                  ),

                  // ROW 4
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton('C', color: Colors.redAccent, textColor: Colors.white, onPressed: clear),
                      _buildButton('0', onPressed: () => inputNumber('0')),
                      _buildButton('=', color: Colors.green, textColor: Colors.white, onPressed: calculate),
                      _buildButton('+', color: Colors.orangeAccent, onPressed: () => inputOperator('+')),
                    ],
                  ),

                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () => Navigator.of(context, rootNavigator: true).maybePop(),
                    child: const Text('Kembali'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
