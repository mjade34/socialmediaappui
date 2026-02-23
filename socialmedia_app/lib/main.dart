import 'package:flutter/material.dart';

// Import the screen files
import 'home/home_screen.dart';
import 'search/search_screen.dart';
import 'messages/messages_screen.dart';
import 'profile/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Social Media App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[200],
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    const SocialFeedScreen(),
    const SearchScreen(),
    const MessagesScreen(),
    const ProfileScreen(),
  ];


  void _onItemTapped(int index) {
    // Ang setState ay nagsasabi sa Flutter na i-rebuild ang UI na may bagong _selectedIndex.
    setState(() {
      _selectedIndex = index;
    });
  }
  // --- WAKAS NG PAGBABAGO ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue, // Kulay ng napiling item
        unselectedItemColor: Colors.grey, // Kulay ng hindi napiling item
        onTap: _onItemTapped, // Tinitiyak na ang ating function ay konektado sa onTap
        showUnselectedLabels: false, // Itinatago ang label ng hindi napiling item
        showSelectedLabels: false, // Itinatago ang label ng napiling item
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}