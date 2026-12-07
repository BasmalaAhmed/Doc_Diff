import 'package:doc_diff_app/features/comparison/presentation/views/home_view.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DocDiff',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'IBM Plex Sans',
        fontFamilyFallback: const ['IBM Plex Sans Arabic'],
      ),
      home: const HomeView(),
    );
  }
}
