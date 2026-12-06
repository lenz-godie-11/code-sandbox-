MaterialApp(
  title: 'My App',
  debugShowCheckedModeBanner: false,
  theme: ThemeData(primarySwatch: Colors.blue),
  home: const HomePage(),
)

Scaffold(
  appBar: AppBar(title: const Text('Home')),
  body: const Center(child: Text('Main Content')),
  floatingActionButton: FloatingActionButton(onPressed: () {}, 
  child: const Icon(Icons.add)),
)

AppBar(
  title: const Text('Dashboard'),
  centerTitle: true,
  actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
)


SafeArea(
  child: const Text('Protected from status bar and notch'),
)


Drawer(
  child: ListView(
    children: const [
      DrawerHeader(child: Text('Menu')),
      ListTile(leading: Icon(Icons.home), title: Text('Home')),
    ],
  ),
)

BottomNavigationBar(
  currentIndex: 0,
  onTap: (index) {},
  items: const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
  ],
)


TabBar(
  tabs: const [
    Tab(icon: Icon(Icons.chat), text: 'Chats'),
    Tab(icon: Icon(Icons.call), text: 'Calls'),
  ],
)


FloatingActionButton(
  onPressed: () {},
  child: const Icon(Icons.add),
)
