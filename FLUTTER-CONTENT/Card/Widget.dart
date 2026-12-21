import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CardWidgetExamples(),
    ),
  );
}

class CardWidgetExamples extends StatelessWidget {
  const CardWidgetExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Card Widget Examples')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Each helper builds a different reusable card-style UI pattern.
          _buildStatsCard(),
          const SizedBox(height: 16),
          _buildSkillsCard(),
          const SizedBox(height: 16),
          _buildOrderStatus(),
        ],
      ),
    );
  }

  // Use a Row to display several compact profile statistics side by side.
  Widget _buildStatsCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _statItem('120', 'Posts'),
            const SizedBox(height: 30, child: VerticalDivider()),
            _statItem('4.5K', 'Followers'),
            const SizedBox(height: 30, child: VerticalDivider()),
            _statItem('310', 'Following'),
          ],
        ),
      ),
    );
  }

  Widget _statItem(String count, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          count,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  // Wrap lets skill chips flow onto another line when space is limited.
  Widget _buildSkillsCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Skills',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(label: Text('Flutter')),
                Chip(label: Text('Dart')),
                Chip(label: Text('Git')),
                Chip(label: Text('Firebase')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // A decorated Container can present a simple order status without a Card.
  Widget _buildOrderStatus() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFDCFCE7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF15803D)),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Color(0xFF15803D), size: 32),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Order Delivered',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF15803D),
                ),
              ),
              SizedBox(height: 4),
              Text('Arrived today at 2:15 PM', style: TextStyle(fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
