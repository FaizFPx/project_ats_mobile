import 'package:flutter/material.dart';

// ======== 1. WIDGET UTAMA (Menu3) ========
class Menu3 extends StatefulWidget {
  const Menu3({super.key});

  @override
  State<Menu3> createState() => _MyCalState();
}

// ======== 2. STATE CLASS (_MyCalState) ========
class _MyCalState extends State<Menu3> {
  // Variabel State
  int number = 0;
  int cal = 0;
  String cals = '0';
  String cals2 = '0';
  int adds = 0;
  int hitung1 = 0;
  int hitung2 = 0;
  String operator_mat = '';
  int hasil = 0;

  // ======== 3. FUNGSI LOGIKA KALKULATOR ========
  void hitung_cal(int v) {
    final String digit = v.toString();
    setState(() {
      cals = digit;

      if (operator_mat.isEmpty) {
        hitung1 = int.parse(cals);
        cals2 = '0';
        hitung2 = 0;
      } else {
        cals2 = digit;
        hitung2 = int.parse(cals2);
      }
    });
  }

  void hasil_cal() {
    if (operator_mat == '+') {
      hasil = hitung1 + hitung2;
    } else if (operator_mat == '/') {
      hasil = (hitung1 / hitung2).round();
    }

    setState(() {
      cals = '$hasil';
    });
  }

  void clear_cal() {
    setState(() {
      cal = 0;
      cals = '0';
      cals2 = '0';
      adds = 0;
      hitung1 = 0;
      hitung2 = 0;
      operator_mat = '';
      hasil = 0;
    });
  }

  void reset() {
    setState(() {
      number = 0;
    });
  }

  // ======== 4. STYLE TOMBOL (disesuaikan seperti versi MyCal) ========
  Widget _buildButton(
    String label, {
    VoidCallback? onPressed,
    Color? color,
    Color? textColor,
  }) {
    final bool isNumber = RegExp(r'^[0-9]$').hasMatch(label);

    return Container(
      margin: const EdgeInsets.all(6),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(70, 70),
          backgroundColor:
              color ?? (isNumber ? Colors.white : Colors.orangeAccent),
          foregroundColor: textColor ?? (isNumber ? Colors.black87 : Colors.white),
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

  // ======== 5. PEMBANGUNAN UI ========
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFF9F3FF),
        
        appBar: AppBar(
          // logo/tombol "kembali" di pojok kiri atas
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          centerTitle: true,
          title: const Text('Kalkulator palsu', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.teal,
        ),
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Tampilan Angka Hasil
              Text(
                cals,
                style: const TextStyle(
                  fontSize: 44,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 12),

              // Tombol-tombol Kalkulator
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton('7', onPressed: () => hitung_cal(7)),
                      _buildButton('8', onPressed: () => hitung_cal(8)),
                      _buildButton('9', onPressed: () => hitung_cal(9)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton('4', onPressed: () => hitung_cal(4)),
                      _buildButton('5', onPressed: () => hitung_cal(5)),
                      _buildButton('6', onPressed: () => hitung_cal(6)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton('1', onPressed: () => hitung_cal(1)),
                      _buildButton('2', onPressed: () => hitung_cal(2)),
                      _buildButton('3', onPressed: () => hitung_cal(3)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton('c', color: Colors.redAccent, onPressed: clear_cal),
                      _buildButton('0', onPressed: () => hitung_cal(0)),
                      _buildButton('=', color: Colors.green, onPressed: hasil_cal),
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
