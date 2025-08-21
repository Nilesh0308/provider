import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart.dart';
import 'home_page.dart';
import 'cart_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Cart()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Amazon Cart Demo',
      home: HomePage(),  // Start the app at new HomePage with search
      routes: {
        HomePage.routeName: (ctx) => HomePage(),
        CartPage.routeName: (ctx) => CartPage(),
      },
    );
  }
}
