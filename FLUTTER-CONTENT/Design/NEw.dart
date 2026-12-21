import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: VisualTestScreen()));

class VisualTestScreen extends StatelessWidget {
  const VisualTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3EF),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          // This screen previews one card component centered on a neutral canvas.
          // Paste any of the Card snippets from Pages 4-6 here to compare designs.
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircleAvatar(
                    radius: 32,
                    backgroundColor: Color(0xFFD6E4FF),
                    child: Text(
                      'AY',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1D4ED8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Amina Yusuf',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF262626),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Follow'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
