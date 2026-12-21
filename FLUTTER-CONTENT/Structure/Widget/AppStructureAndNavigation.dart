// MaterialApp sets app-wide configuration and chooses the first screen.
MaterialApp(
  title: 'My App',
  debugShowCheckedModeBanner: false,
  theme: ThemeData(primarySwatch: Colors.blue),
  home: const HomePage(),
)

// Scaffold provides the standard page layout areas.
Scaffold(
  appBar: AppBar(title: const Text('Home')),
  body: const Center(child: Text('Main Content')),
  floatingActionButton: FloatingActionButton(onPressed: () {}, 
  child: const Icon(Icons.add)),
)

// AppBar actions place common page actions beside the title.
AppBar(
  title: const Text('Dashboard'),
  centerTitle: true,
  actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
)


// SafeArea keeps content clear of notches and system status areas.
SafeArea(
  child: const Text('Protected from status bar and notch'),
)


// Drawer holds navigation destinations that slide in from the page edge.
Drawer(
  child: ListView(
    children: const [
      DrawerHeader(child: Text('Menu')),
      ListTile(leading: Icon(Icons.home), title: Text('Home')),
    ],
  ),
)

// BottomNavigationBar switches between the app's primary sections.
BottomNavigationBar(
  currentIndex: 0,
  onTap: (index) {},
  items: const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
  ],
)


// TabBar presents related views as selectable tabs.
TabBar(
  tabs: const [
    Tab(icon: Icon(Icons.chat), text: 'Chats'),
    Tab(icon: Icon(Icons.call), text: 'Calls'),
  ],
)


// FloatingActionButton highlights the page's main action.
FloatingActionButton(
  onPressed: () {},
  child: const Icon(Icons.add),
)
