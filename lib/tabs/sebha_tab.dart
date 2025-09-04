import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int counter = 0;
  int phraseIndex = 0;
  double rotationTurns = 0; // rotation state

  final List<String> phrases = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
  ];

  void _incrementCounter() {
    setState(() {
      counter++;
      if (counter > 33) {
        counter = 1;
        phraseIndex = (phraseIndex + 1) % phrases.length;
      }

      // rotate 30° each tap
      rotationTurns += 1 / 12;
    });
  }

  @override
  Widget build(BuildContext context) {
    // ناخد حجم الشاشة
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "سَبِّحِ اسْمَ رَبِّكَ الأَعْلَى",
            style: GoogleFonts.elMessiri(
              textStyle: const TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: screenHeight * 0.05),
          GestureDetector(
            onTap: _incrementCounter,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // sebha head فوق
                Image.asset(
                  'assets/images/sebha_head.png',
                  width: screenWidth * 0.3,
                ),
                // sebha body تحت
                Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedRotation(
                      turns: rotationTurns,
                      duration: const Duration(milliseconds: 400),
                      child: Image.asset(
                        'assets/images/sebha_body.png',
                        width: screenWidth * 0.75,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),
                    Column(
                      children: [
                        Text(
                          phrases[phraseIndex],
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "$counter",
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
