import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Importa tu HomeScreen
import 'home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // EL SECRETO ESTÁ AQUÍ: MaterialApp es el envoltorio principal
    return MaterialApp(
      title: 'Sorteos Noelito',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}