import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // ← Añade esta línea
import 'package:shoping_app/model/cart_model.dart';
import 'package:shoping_app/pages/intro_pages.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartModel(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: IntroPages(),
      ),
    );
  }
}
