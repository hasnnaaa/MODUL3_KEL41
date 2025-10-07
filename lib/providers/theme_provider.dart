import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  // Secara default, tema dimulai dengan mode terang (light).
  ThemeMode _themeMode = ThemeMode.light;

  // Getter agar widget lain bisa membaca kondisi tema saat ini.
  ThemeMode get themeMode => _themeMode;

  // Fungsi untuk mengubah tema.
  void toggleTheme(bool isDarkMode) {
    _themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;
    // Beri tahu semua widget yang mendengarkan bahwa tema telah berubah.
    notifyListeners();
  }
}