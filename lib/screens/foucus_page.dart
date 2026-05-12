import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_app/provider/theme_provider.dart';

class FoucusPage extends StatefulWidget {
  const FoucusPage({super.key});

  @override
  State<FoucusPage> createState() => _FoucusPageState();
}

class _FoucusPageState extends State<FoucusPage> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("data"),
        actions: [
          IconButton(
            onPressed: () {
              themeProvider.changeTheme(!themeProvider.isDark);
            },
            icon: Icon(
              themeProvider.isDark ? Icons.light_mode : Icons.dark_mode,
            ),
          ),
        ],
      ),
    );
  }
}
