import 'package:flutter/material.dart';

void main() => runApp(
  const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: DestinationCardScreen(),
  ),
);

class DestinationCardScreen extends StatelessWidget {
  const DestinationCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3EF),
      body: Center(
        child: Card(
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: SizedBox(
            height: 180,
            width: 300,
            child: Stack(
              children: [
                // Stack layers the image placeholder, favorite badge, and caption.
                Container(
                  color: const Color(0xFFD6E4FF),
                  alignment: Alignment.center,
                  child: const Text(
                    'Image',
                    style: TextStyle(color: Color(0xFF1D4ED8)),
                  ),
                ),
                const Positioned(
                  top: 12,
                  right: 12,
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.favorite,
                      color: Color(0xFF991B1B),
                      size: 18,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    color: const Color(0xFF262626),
                    padding: const EdgeInsets.all(12),
                    child: const Text(
                      'Mountain trip',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
