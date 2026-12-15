import 'package:course_app/core/configs/assets/app_image.dart';
import 'package:course_app/features/auth/presentation/pages/profile_page.dart';
import 'package:course_app/features/countries/presentation/pages/catalog.dart';
import 'package:course_app/features/countries/presentation/pages/my_favorite.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  static const _pages = [MyFavorites(), CatalogPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        leadingWidth: 64,
        titleSpacing: 10,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Image.asset(AppImage.logo),
        ),
        title: Text("Bilim Eassy", style: Theme.of(context).textTheme.titleSmall),
        automaticallyImplyLeading: false,
      ),

      body: _pages[tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: "Home"),
          NavigationDestination(icon: Icon(Icons.category), label: "Catalog"),
          NavigationDestination(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
