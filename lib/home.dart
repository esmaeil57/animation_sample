import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _counter = 0;
  double _rotationAngle = 0.0;

  final List<String> azkar = ["سبحان الله", "الحمدلله", "الله أكبر"];

  void _incrementCounter() {
    setState(() {
      _counter++;
      _rotationAngle += 33.0;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
      _rotationAngle = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
   String currentZikr = azkar[(_counter ~/ 33) % azkar.length];
    int subCounter = (_counter % 33) + 1;

    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/default_bg.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            'SEBHA',
            style: TextStyle(
              fontSize: 36,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.only(top: 77),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage("assets/headSebha.png"),
                      alignment: Alignment.topCenter),
                ),
                child: Transform.rotate(
                  angle: _rotationAngle * (3.1415926535 / 180),
                  child: GestureDetector(
                    onTap: (){},
                    child: Image.asset(
                      "assets/bodySebha.png",
                      alignment: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),
              const Text(
                "عدد التسبيحات الكلي",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color.fromARGB(255, 200, 178, 149),
                ),
                child: Text(
                  '$_counter',
                  style: const TextStyle(fontSize: 28),
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                "العدد الحالي (من 33)",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color.fromARGB(255, 200, 178, 149),
                ),
                child: Text(
                  '$subCounter / 33',
                  style: const TextStyle(fontSize: 26),
                ),
              ),
              const SizedBox(height: 25),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: Colors.brown,
                ),
                child: InkWell(
                  onTap: _incrementCounter,
                  borderRadius: BorderRadius.circular(20),
                  child: Text(
                    currentZikr,
                    style: const TextStyle(fontSize: 25, color: Colors.black54),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _resetCounter,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  "إعادة تصفير",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
