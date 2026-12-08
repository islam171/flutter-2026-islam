import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop/cart_screen.dart';
import 'package:shop/models/cart.dart';
import 'package:shop/page/main_page.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (_) => Cart(), child: const Shell()));
}

class Shell extends StatelessWidget {
  const Shell({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      textTheme: TextTheme(
        displayLarge: const TextStyle(
          fontSize: 72,
          fontWeight: FontWeight.bold
        ),
        titleMedium: const TextStyle(
          fontSize: 16,
        ),
        titleSmall: const TextStyle(
          fontSize: 16,
          color: Colors.red
        )
      )
    ),
    darkTheme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.red,
        brightness: Brightness.dark,
      ),
    ),
    themeMode: ThemeMode.system,
    routes: {'/': (_) => MainPage(), '/cart': (_) => CartScreen()},
    debugShowCheckedModeBanner: false,
  );
}
