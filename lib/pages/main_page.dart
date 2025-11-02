import 'package:flutter/material.dart';
import 'menu_1.dart';
import 'menu_2.dart';
import 'menu_3.dart';
import 'menu_4.dart';


class MainPage extends StatelessWidget {
  const MainPage({super.key});

  void navigateTo(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Halaman Utama', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal, 
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Baris pertama
            Row(
              mainAxisAlignment: MainAxisAlignment.center, // ubah dari spaceEvenly
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    maximumSize: const Size(250, 250),
                    minimumSize: const Size(250, 250),
                    backgroundColor: Colors.greenAccent,
                  ),
                  onPressed: () => navigateTo(context, const Menu1()),
                  child: const Image(
                    image: AssetImage('assets/images/logo_dzikir.png'),
                    width: 180,
                    height: 180,
                  ),
                ),
                const SizedBox(width: 25), // atur jarak horizontal antar tombol
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    maximumSize: const Size(250, 250),
                    minimumSize: const Size(250, 250),
                    backgroundColor: Colors.greenAccent,
                  ),
                  onPressed: () => navigateTo(context, const Menu2()),
                  child: const Image(
                    image: AssetImage('assets/images/logo_calculator.png'),
                    width: 180,
                    height: 180,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25), // Spasi antar baris
            // Baris kedua
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton( //menu kalkulator palsu
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    maximumSize: const Size(250, 250),
                    minimumSize: const Size(250, 250),
                  backgroundColor: Colors.greenAccent
                  ),
                  onPressed: () => navigateTo(context, const Menu3()),
                  child: const Image(
                    image: AssetImage( 'assets/images/logo_calculator.png'),
                    width: 180, 
                    height: 180,),
                ),
                const SizedBox(width: 25), // atur jarak horizontal antar tombol
                ElevatedButton( //menu about
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    maximumSize: const Size(250, 250),
                    minimumSize: const Size(250, 250),
                  backgroundColor: Colors.greenAccent
                  ),
                  onPressed: () => navigateTo(context, const Menu4()),
                  child: const Image(
                    image: AssetImage( 'assets/images/logo_about.png'),
                    width: 100, 
                    height: 100,),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}