Card(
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
)

// Helper widget:
Widget _statItem(String count, String label) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(count, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
    ],
  );
}


Card(
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Skills', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: const [
            Chip(label: Text('Flutter')),
            Chip(label: Text('Dart')),
            Chip(label: Text('Git')),
            Chip(label: Text('Firebase')),
          ],
        ),
      ],
    ),
  ),
)


Container(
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
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: const [
          Text(
            'Order Delivered',
            style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF15803D)),
          ),
          SizedBox(height: 4),
          Text('Arrived today at 2:15 PM', style: TextStyle(fontSize: 12)),
        ],
      ),
    ],
  ),
)
