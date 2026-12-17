import 'package:flutter/material.dart';
import 'features/owner/presentation/owner_page.dart';

void main() {
  runApp(const KopiKitaApp());
}

class KopiKitaApp extends StatelessWidget {
  const KopiKitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KopiKita',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD2863A),
        ),
      ),
      home: const OwnerPage(),
    );
  }
}