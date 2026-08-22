import 'package:calculator/screen/calculator_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'model/result_value_model.dart';
import 'model/theme_model.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(
          create: (context) =>
              ResultValueProvider(resultValue: '', detailView: ''),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Calculator App',
        theme: themeProvider.currentTheme,
        home: CalculatorScreen(),
      ),
    );
  }
}
