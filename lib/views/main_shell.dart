import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_app/views/home_view.dart';
import 'package:news_app/views/bookmarks_view.dart';
import 'package:news_app/services/theme_service.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  _MainShellState createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  final List<Widget> _pages = [HomeView(), BookmarksView()];

  String get _title => _currentIndex == 0 ? 'News App' : 'Bookmarks';

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeService.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: Text(_title),
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.brightness_7 : Icons.brightness_2),
            onPressed: () async {
              final newVal = await ThemeService.toggleTheme();
              Get.changeThemeMode(newVal ? ThemeMode.dark : ThemeMode.light);
              setState(() {});
            },
          ),
        ],
      ),
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmarks),
            label: 'Bookmarks',
          ),
        ],
      ),
    );
  }
}
