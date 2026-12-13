import 'package:flutter/material.dart';

import 'screens/home.dart';
import 'screens/library.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:adtflutter/models/book.dart';

// Initializes Hive storage and registers the Book adapter before launching ReadMedia.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(BookAdapter());

  // Opens the box for storing previously searched books.
  await Hive.openBox<Book>('bookCache');

  await Hive.openBox<Book>('savedBooks');

  runApp(const ReadMediaApp());
}

class ReadMediaApp extends StatelessWidget {
  const ReadMediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ReadMedia',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF080808),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF23ECE8),
          secondary: Color(0xFFF62B54),
          surface: Color(0xFF151515),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF080808),
          elevation: 0,
          centerTitle: false,
        ),
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int selectedIndex = 0;

  // final List<Widget> screens = const [HomeScreen(), LibraryScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: selectedIndex == 0 ? const HomeScreen() : const LibraryScreen(),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF151515),
        indicatorColor: const Color(0xFF23ECE8).withValues(alpha: 0.15),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore, color: Color(0xFF23ECE8)),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            selectedIcon: Icon(Icons.bookmark, color: Color(0xFFF62B54)),
            label: 'Library',
          ),
        ],
      ),
    );
  }
}
