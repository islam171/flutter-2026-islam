import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop/cart_badge.dart';
import 'package:shop/models/theme.dart';
import 'package:shop/screens/books_screen.dart';
import 'package:shop/screens/favorite_screen.dart';
import 'package:shop/screens/profile_screen.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int pageIndex = 0;
  final List pages = [BooksScreen(), FavoriteScreen(), ProfileScreen()];

  navigateTap(int index) {
    setState(() {
      pageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Consumer<ThemeModel>(
            builder: (context, theme, _) {
              IconButton(
                onPressed: () {},
                icon: Icon(true ? Icons.wb_sunny : Icons.wb_sunny_outlined),
              );
            },
          ),
          CartBadge(),
        ],
      ),
      body: pages[pageIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorite",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        currentIndex: pageIndex,
        onTap: navigateTap,
      ),
    );
  }
}
