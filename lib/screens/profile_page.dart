import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_app/provider/language_provider.dart';
import 'package:to_do_app/provider/theme_provider.dart';
import 'package:to_do_app/screens/calendar_page.dart';
import 'package:to_do_app/screens/foucus_page.dart';
import 'package:to_do_app/screens/index_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final int _index = 0;
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,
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
                onPressed: () {},
                icon: Icon(
                  Icons.home_outlined,
                  color: _index == 0
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).textTheme.bodyMedium?.color,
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
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).textTheme.bodyMedium?.color,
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
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).textTheme.bodyMedium?.color,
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
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).textTheme.bodyMedium?.color,
                ),
              ),
            ],
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage("assets/images/home.png"),
              ),
              const SizedBox(height: 20),
              Text(
                "Shahd Ahmed",
                style: textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _taskCard(context, "10 Task left"),
                  const SizedBox(width: 10),
                  _taskCard(context, "5 Task done"),
                ],
              ),
              const SizedBox(height: 30),
              Expanded(
                child: ListView(
                  children: [
                    _sectionTitle("Settings"),
                    _listItem(context, Icons.settings, "App Settings"),
                    darkmodeswitch(),

                    language(),
                    const SizedBox(height: 20),
                    _sectionTitle("Account"),
                    _listItem(context, Icons.person, "Change account name"),
                    _listItem(context, Icons.lock, "Change account password"),
                    _listItem(context, Icons.image, "Change account Image"),
                    const SizedBox(height: 20),
                    _sectionTitle("Uptodo"),
                    _listItem(context, Icons.info_outline, "About US"),
                    _listItem(context, Icons.question_mark, "FAQ"),
                    _listItem(context, Icons.help_outline, "Help & Feedback"),
                    _listItem(context, Icons.support_agent, "Support US"),
                    const SizedBox(height: 20),
                    _logoutButton(context),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class language extends StatelessWidget {
  const language({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        Icons.language,
        color: Theme.of(context).textTheme.bodyMedium?.color,
      ),
      title: const Text("Language"),
      trailing: Consumer<LanguageProvider>(
        builder: (context, langProvider, child) {
          return Switch(
            value: langProvider.isArabic,
            onChanged: (value) {
              langProvider.changeLanguage(value);
            },
            activeThumbColor: Theme.of(context).colorScheme.primary,
          );
        },
      ),
    );
  }
}

class darkmodeswitch extends StatelessWidget {
  const darkmodeswitch({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        Icons.brightness_6,
        color: Theme.of(context).textTheme.bodyMedium?.color,
      ),
      title: const Text("Dark Mode"),
      trailing: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return Switch(
            value: themeProvider.isDark,
            onChanged: (value) {
              themeProvider.changeTheme(value);
            },
            activeThumbColor: Theme.of(context).colorScheme.primary,
          );
        },
      ),
    );
  }
}

Widget _taskCard(BuildContext context, String text) {
  final colorScheme = Theme.of(context).colorScheme;
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    decoration: BoxDecoration(
      color: colorScheme.surface,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
  );
}

Widget _listItem(BuildContext context, IconData icon, String title) {
  final textTheme = Theme.of(context).textTheme;
  return ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon, color: textTheme.bodyMedium?.color),
    title: Text(title, style: textTheme.bodyMedium),
    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    onTap: () {},
  );
}

Widget _sectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.grey,
      ),
    ),
  );
}

Widget _logoutButton(BuildContext context) {
  return ListTile(
    contentPadding: EdgeInsets.zero,
    leading: const Icon(Icons.logout, color: Colors.red),
    title: const Text("Log out", style: TextStyle(color: Colors.red)),
    onTap: () {},
  );
}
