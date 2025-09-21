import 'package:flutter/material.dart';

import '../widgets/main_drawer.dart';
import './favorates_screen.dart';
import './caregory_screen.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  final List<Map<String, dynamic>> _pages = const [
    {'page': CategoryScreen(), 'title': 'Categories'},
    {'page': FavoratesScreen(), 'title': 'Your Favorites'},
    // {'page': NewsScreen(), 'title': 'Campus Chronicle'},
  ];

  int _selectedIndex = 0;

  void _selectedpage(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_pages[_selectedIndex]['title'])),
      drawer: const MainDrawer(),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Theme.of(context).primaryColor,
        selectedItemColor: Theme.of(context).colorScheme.secondary,
        unselectedItemColor: Colors.white,
        onTap: _selectedpage,
        currentIndex: _selectedIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categories',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorites'),
          // BottomNavigationBarItem(icon: Icon(Icons.newspaper), label: 'News'),
        ],
      ),
      body: _pages[_selectedIndex]['page'],
    );
  }
}
