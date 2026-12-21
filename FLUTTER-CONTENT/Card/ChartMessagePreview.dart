import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChartMessagePreview(),
    ),
  );
}

class ChartMessagePreview extends StatelessWidget {
  const ChartMessagePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            // ListTile aligns an avatar, message details, and timestamp.
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFD6E4FF),
                child: Text(
                  'SA',
                  style: TextStyle(
                    color: Color(0xFF1D4ED8),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: const Text(
                'Sara Ahmed',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text('See you at the lab tomorrow'),
              trailing: Text(
                '2:45 PM',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
