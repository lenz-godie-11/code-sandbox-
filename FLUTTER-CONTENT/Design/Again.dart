import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AllVisualQuestionsApp(),
    ));

class AllVisualQuestionsApp extends StatefulWidget {
  const AllVisualQuestionsApp({super.key});

  @override
  State<AllVisualQuestionsApp> createState() => _AllVisualQuestionsAppState();
}

class _AllVisualQuestionsAppState extends State<AllVisualQuestionsApp> {
  // This index selects which visual example is currently displayed.
  int _selectedIndex = 0;

  final List<String> _titles = [
    '1. Profile Card (Amina)',
    '2. Product Card (Headphones)',
    '3. Chat Tile (Sara)',
    '4. Dark Mode Toggle',
    '5. Counter Widget',
    '6. Account Tile',
    '7. Email Sign-In',
    '8. Like Pill Button',
    '9. Completed Task',
    '10. Destination Card',
    '11. Horizontal Stories',
    '12. Delete + SnackBar Screen',
    '13. Contacts List Screen',
    '14. Gallery 2x2 Grid Screen',
  ];

  @override
  Widget build(BuildContext context) {
    // Keep the examples in the same order as the dropdown titles.
    final List<Widget> screens = [
      _wrapComponent(const Question1ProfileCard()),
      _wrapComponent(const Question2ProductCard()),
      _wrapComponent(const Question3ChatTile()),
      _wrapComponent(const Question4DarkModeCard()),
      _wrapComponent(const Question5Counter()),
      _wrapComponent(const Question6AccountTile()),
      _wrapComponent(const Question7SignInCard()),
      _wrapComponent(const Question8LikeButton()),
      _wrapComponent(const Question9TaskCard()),
      _wrapComponent(const Question10DestinationCard()),
      _wrapComponent(const Question11StoriesRow()),
      const Question12DeleteScreen(),
      const Question13ContactsScreen(),
      const Question14GalleryScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: DropdownButton<int>(
          value: _selectedIndex,
          underline: const SizedBox(),
          isExpanded: true,
          items: List.generate(
            _titles.length,
            (i) => DropdownMenuItem(value: i, child: Text(_titles[i])),
          ),
          // Updating the index rebuilds the app with the newly selected example.
          onChanged: (val) => setState(() => _selectedIndex = val!),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: _selectedIndex > 0
                ? () => setState(() => _selectedIndex--)
                : null,
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward),
            onPressed: _selectedIndex < _titles.length - 1
                ? () => setState(() => _selectedIndex++)
                : null,
          ),
        ],
      ),
      body: screens[_selectedIndex],
    );
  }

  Widget _wrapComponent(Widget child) {
    return Container(
      color: const Color(0xFFF5F3EF),
      alignment: Alignment.center,
      padding: const EdgeInsets.all(24),
      child: child,
    );
  }
}

// ============================================================================
// PAGE 4
// ============================================================================

// 1. Profile Card
class Question1ProfileCard extends StatelessWidget {
  const Question1ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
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
                style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1D4ED8)),
              ),
            ),
            const SizedBox(height: 12),
            const Text('Amina Yusuf', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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
    );
  }
}

// 2. Product Card
class Question2ProductCard extends StatelessWidget {
  const Question2ProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 140,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFE5E2DC),
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: const Text('Image'),
            ),
            const SizedBox(height: 12),
            const Text('Headphones', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text('\$79', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF262626),
                  foregroundColor: Colors.white,
                ),
                child: const Text('Add to cart'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 3. Chat Tile
class Question3ChatTile extends StatelessWidget {
  const Question3ChatTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFD6E4FF),
          child: Text('SA', style: TextStyle(color: Color(0xFF1D4ED8), fontWeight: FontWeight.bold)),
        ),
        title: const Text('Sara Ahmed', style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text('See you at the lab tomorrow'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text('10:42', style: TextStyle(fontSize: 12, color: Colors.grey)),
            SizedBox(height: 4),
            CircleAvatar(
              radius: 10,
              backgroundColor: Color(0xFF1D4ED8),
              child: Text('3', style: TextStyle(fontSize: 11, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// PAGE 5
// ============================================================================

// 4. Dark Mode Toggle Card (Interactive)
class Question4DarkModeCard extends StatefulWidget {
  const Question4DarkModeCard({super.key});

  @override
  State<Question4DarkModeCard> createState() => _Question4DarkModeCardState();
}

class _Question4DarkModeCardState extends State<Question4DarkModeCard> {
  // The switch and label both read this local state.
  bool isDark = true;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Dark mode', style: TextStyle(fontSize: 16)),
                Switch(
                  value: isDark,
                  onChanged: (val) => setState(() => isDark = val),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              isDark ? 'Dark mode is ON' : 'Dark mode is OFF',
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

// 5. Counter Widget (Interactive)
class Question5Counter extends StatefulWidget {
  const Question5Counter({super.key});

  @override
  State<Question5Counter> createState() => _Question5CounterState();
}

class _Question5CounterState extends State<Question5Counter> {
  // setState updates this value and refreshes the displayed count.
  int count = 3;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Count: $count', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            OutlinedButton(
              onPressed: () => setState(() => count--),
              child: const Icon(Icons.remove),
            ),
            const SizedBox(width: 16),
            ElevatedButton(
              onPressed: () => setState(() => count++),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF262626),
                foregroundColor: Colors.white,
              ),
              child: const Icon(Icons.add),
            ),
          ],
        ),
      ],
    );
  }
}

// 6. Account Settings Tile
class Question6AccountTile extends StatelessWidget {
  const Question6AccountTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: const ListTile(
        leading: CircleAvatar(
          backgroundColor: Color(0xFFD6E4FF),
          child: Icon(Icons.person, color: Color(0xFF1D4ED8)),
        ),
        title: Text('Account', style: TextStyle(fontWeight: FontWeight.bold)),


Card(
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  child: ListTile(
    leading: Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFFEDE9FE),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Icon(Icons.music_note, color: Color(0xFF6D28D9)),
    ),
    title: const Text('Midnight Rain', style: TextStyle(fontWeight: FontWeight.bold)),
    subtitle: const Text('Taylor Swift'),
    trailing: IconButton(
      onPressed: () {},
      icon: const Icon(Icons.play_arrow),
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
