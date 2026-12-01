import 'package:flutter/material.dart';

const forest = Color(0xFF23463A);
const ink = Color(0xFF213229);
const muted = Color(0xFF506359);
const paper = Color(0xFFF7F5EF);
const sage = Color(0xFFE6EEE4);
const line = Color(0xFFD9DFD5);

final houseTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
      seedColor: forest,
      primary: forest,
      surface: Colors.white,
      onSurface: ink),
  scaffoldBackgroundColor: paper,
  appBarTheme: const AppBarTheme(
      backgroundColor: paper,
      surfaceTintColor: Colors.transparent,
      foregroundColor: forest),
  navigationBarTheme: const NavigationBarThemeData(
    backgroundColor: Colors.white,
    indicatorColor: sage,
    height: 65,
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      minimumSize: const Size.fromHeight(50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    isDense: true,
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
    enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: line),
        borderRadius: BorderRadius.circular(10)),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
  ),
);

class BrandMark extends StatelessWidget {
  const BrandMark({super.key});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
                color: forest, borderRadius: BorderRadius.circular(9)),
            child: const Padding(
              padding: EdgeInsets.all(8),
              child: Icon(Icons.forest_outlined, color: Colors.white, size: 20),
            ),
          ),
          const SizedBox(width: 9),
          const Text('RIMBA HOUSE',
              style: TextStyle(
                  color: forest,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2.2,
                  fontSize: 15)),
        ],
      );
}

class Heading extends StatelessWidget {
  const Heading(this.text, {super.key, this.size = 28});

  final String text;
  final double size;

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: TextStyle(
            fontSize: size,
            height: 1.08,
            fontWeight: FontWeight.w800,
            color: ink,
            letterSpacing: -.65),
      );
}

class PageScroll extends StatelessWidget {
  const PageScroll({super.key, required this.child, this.maxWidth = 660});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: child,
            ),
          ),
        ),
      );
}
