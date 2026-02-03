import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:to_do_app/screens/calendar_page.dart';
import 'package:to_do_app/screens/foucus_page.dart';
import 'package:to_do_app/screens/index_page.dart';
import 'package:to_do_app/screens/profile_page.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final int _index = 0;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,

      ////////////////////
      appBar: AppBar(
        leading: Icon(Icons.menu),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Image.asset("assets/images/home.png", width: 30, height: 30),
          ),
        ],
        title: Center(child: Text("Index")),
      ),
      ///////////////////
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const IndexPage()),
          );
        },
        backgroundColor: colorScheme.primary,
        shape: CircleBorder(),
        child: Icon(Icons.add, size: 32),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      ////////////////
      bottomNavigationBar: BottomAppBar(
        color: Theme.of(context).bottomNavigationBarTheme.backgroundColor,
        shape: CircularNotchedRectangle(),
        notchMargin: 6,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Home()),
                  );
                },
                icon: Icon(
                  Icons.home_outlined,
                  color: _index == 0
                      ? textTheme.bodyLarge?.color
                      : textTheme.bodyMedium?.color,
                ),
              ),
              /////////////////
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CalendarPage(),
                    ),
                  );
                },
                icon: Icon(
                  Icons.calendar_month_outlined,
                  color: _index == 1
                      ? textTheme.bodyLarge?.color
                      : textTheme.bodyMedium?.color,
                ),
              ),
              SizedBox(width: 20),
              ///////////////
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const FoucusPage()),
                  );
                },
                icon: Icon(
                  Icons.timer_outlined,
                  color: _index == 2
                      ? textTheme.bodyLarge?.color
                      : textTheme.bodyMedium?.color,
                ),
              ),

              /////////////////
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfilePage(),
                    ),
                  );
                },
                icon: Icon(
                  Icons.person_outlined,
                  color: _index == 3
                      ? textTheme.bodyLarge?.color
                      : textTheme.bodyMedium?.color,
                ),
              ),
            ],
          ),
        ),
      ),
      /////////////
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 50),
            Image.asset("assets/images/home.png", width: 277, height: 277),
            SizedBox(height: 5),
            Text(
              "What do you want to do today?",
              style: GoogleFonts.lato(
                textStyle: textTheme.bodyLarge?.copyWith(fontSize: 20),
              ),
            ),

            Text(
              "Tap + to add your tasks",
              style: GoogleFonts.lato(
                textStyle: textTheme.bodyLarge?.copyWith(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
