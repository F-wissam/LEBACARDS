//the designing area which are shown on main screen 

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LocationDetailScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final String description;

  const LocationDetailScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A), 
      appBar: AppBar(
        title: Text("TOURIST GUIDE", style: GoogleFonts.cinzel(fontSize: 22, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green.shade800, 
      ),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(subtitle.toUpperCase(), style: GoogleFonts.cinzel(fontSize: 18, color: Colors.greenAccent, letterSpacing: 2)),
            const SizedBox(height: 20),
            Text(title, textAlign: TextAlign.center, style: GoogleFonts.playfairDisplay(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 30),
            
            Divider(color: Colors.green.shade800, thickness: 2, indent: 40, endIndent: 40),
            const SizedBox(height: 30),
            
            Text(description, textAlign: TextAlign.center, style: GoogleFonts.playfairDisplay(fontSize: 22, height: 1.6, color: Colors.white70)),
            
            const SizedBox(height: 60),
            
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
                backgroundColor: Colors.green.shade800,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              icon: const Icon(Icons.flight_takeoff, color: Colors.white),
              label: Text("NEXT DESTINATION", style: GoogleFonts.cinzel(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
              onPressed: () => Navigator.pop(context, 'next'),
            ),
          ],
        ),
      ),
    );
  }
}