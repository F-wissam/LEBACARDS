

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animated_text_kit/animated_text_kit.dart'; 

import 'tourist_data.dart';
import 'location_detail_screen.dart';

void main() {
  runApp(const LebacardsApp());
}

class LebacardsApp extends StatelessWidget {
  const LebacardsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lebacards',
      theme: ThemeData.dark().copyWith(
        textTheme: GoogleFonts.playfairDisplayTextTheme(ThemeData.dark().textTheme),
      ),
      home: const FlashcardScreen(),
    );
  }
}

class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({super.key});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  int currentIndex = 0; 

// Function to navigate to the detail screen and handle the result when the user taps "Next Location"

  void _flipCard() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LocationDetailScreen(
          title: lebanonLocations[currentIndex]['title']!,
          subtitle: lebanonLocations[currentIndex]['subtitle']!,
          description: lebanonLocations[currentIndex]['description']!,
        ),
      ),
    );

// LOOP for when the user taps "Next Location" in the detail screen
    if (result == 'next') { 
      setState(() {
        currentIndex = (currentIndex + 1) % lebanonLocations.length;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A), 
      appBar: AppBar(
        title: Text("LEBACARDS", style: GoogleFonts.cinzel(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 2)),
        centerTitle: true,
        backgroundColor: Colors.green.shade800, 
      ),
      body: Center(
        child: GestureDetector(
          onTap: _flipCard,
          child: Container(
            height: 450,
            width: 320,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1B263B), 
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.green.shade700, width: 2),
              boxShadow: [
                BoxShadow(color: Colors.green.withOpacity(0.15), blurRadius: 30, spreadRadius: 5)
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.travel_explore, size: 70, color: Colors.greenAccent),
                const SizedBox(height: 30),
                Text("MUST VISIT:", style: GoogleFonts.cinzel(fontSize: 18, color: Colors.grey, letterSpacing: 2)),
                const SizedBox(height: 20),
                
                SizedBox(
                  height: 100,
                  child: AnimatedTextKit(
                    key: ValueKey<int>(currentIndex), 
                    animatedTexts: [
                      TypewriterAnimatedText(
                        lebanonLocations[currentIndex]['title']!,
                        textAlign: TextAlign.center,
                        textStyle: GoogleFonts.playfairDisplay(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.white),
                        speed: const Duration(milliseconds: 100), 
                      ),
                    ],
                    totalRepeatCount: 1,
                    displayFullTextOnTap: true,
                  ),
                ),
                
                const SizedBox(height: 30),
                const Text("Tap card to explore", style: TextStyle(fontSize: 16, color: Colors.white54, fontStyle: FontStyle.italic)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}