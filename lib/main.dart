import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/theme_provider.dart';
import 'widget/navigation.dart';

void main() {
  runApp(
    // Gunakan MultiProvider untuk mendaftarkan lebih dari satu provider.
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()), // <-- Daftarkan provider baru
      ],
      child: const CountryApp(),
    ),
  );
}

class CountryApp extends StatelessWidget {
  const CountryApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Gunakan Consumer untuk mendapatkan state dari ThemeProvider.
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'ApiCountries Demo',
          debugShowCheckedModeBanner: false,
          
          // Tentukan tema untuk mode terang.
          theme: ThemeData(
            brightness: Brightness.light,
            primarySwatch: Colors.blue,
          ),

          // Tentukan tema untuk mode gelap.
          darkTheme: ThemeData(
            brightness: Brightness.dark,
          ),

          // Atur mode tema berdasarkan state dari provider.
          themeMode: themeProvider.themeMode,

          home: const NavigationPage(),
        );
      },
    );
  }
}
