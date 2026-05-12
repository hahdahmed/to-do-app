import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// import 'package:to_do_app/provider/provider_theme.dart';
import 'package:to_do_app/provider/theme_provider.dart';

class HomeProvider extends StatefulWidget {
  const HomeProvider({super.key});

  @override
  State<HomeProvider> createState() => _HomeProviderState();
}

class _HomeProviderState extends State<HomeProvider> {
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
