import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:deber_03/providers/favorites_provider.dart';
import 'package:deber_03/screens/home/home_screen.dart';
import 'package:deber_03/screens/favorite/favorite_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => FavoritesProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Deber 03',
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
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

  void _select(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: const [HomeScreen(), FavoritesScreen()],
      ),
      bottomNavigationBar: BottomAppBar(
        color: const Color(0xFFF1EDF4),
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                tooltip: 'Todos',
                iconSize: 28,
                icon: Icon(
                  Icons.grid_view,
                  color: _selectedIndex == 0
                      ? Colors.blue.shade800
                      : Colors.grey,
                ),
                onPressed: () => _select(0),
              ),
              const SizedBox(width: 16),
              IconButton(
                tooltip: 'Favoritos',
                iconSize: 28,
                icon: Icon(
                  Icons.favorite,
                  color: _selectedIndex == 1 ? Colors.red : Colors.grey,
                ),
                onPressed: () => _select(1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
