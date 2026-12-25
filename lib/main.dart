import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'providers/produk_provider.dart';
import 'screens/katalog_screen.dart';

void main() {
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  runApp(
    ChangeNotifierProvider(
      create: (_) => ProdukProvider(),
      child: const BiledKuApp(),
    ),
  );
}


class BiledKuApp extends StatefulWidget {
  const BiledKuApp({super.key});

  @override
  State<BiledKuApp> createState() => _BiledKuAppState();
}

class _BiledKuAppState extends State<BiledKuApp> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BiledKu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: Stack(
        children: [
          const KatalogScreen(),
          Positioned(
            right: 16,
            bottom: 100,
            child: FloatingActionButton.small(
              onPressed: () {
                setState(() => isDarkMode = !isDarkMode);
              },
              child: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            ),
          ),
        ],
      ),
    );
  }
}