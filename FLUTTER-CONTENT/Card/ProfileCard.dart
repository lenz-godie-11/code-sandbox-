import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfileScreenCard(),
    ),
  );
}

class ProfileScreenCard extends StatelessWidget {
  const ProfileScreenCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Center(
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                  // CircleAvatar uses initials as a simple profile-image fallback.
                const CircleAvatar(
                  radius: 32,
                  backgroundColor: Color(0xFFD6E4FF),
                  child: Text(
                    'AY',
                    style: TextStyle(
                      fontSize: 18,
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
                const SizedBox(height: 4),
                const Text('Flutter Developer'),
                const SizedBox(height: 16),
                // Replace this callback with follow-state logic when making it interactive.
                ElevatedButton(onPressed: () {}, child: const Text('Follow')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
