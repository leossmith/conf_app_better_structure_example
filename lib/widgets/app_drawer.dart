import 'package:flutter/material.dart';
import '../screens.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF14336c)),
            child: Image.network(
              'https://open-conf.gr/wp-content/uploads/2025/05/open-conf_logo_transparent.png',
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Navigator.pushReplacementNamed(context, Screens.home);
            },
          ),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text('Speakers'),
            onTap: () {
              Navigator.pushReplacementNamed(context, Screens.speakers);
            },
          ),
          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: const Text('Agenda'),
            onTap: () {
              Navigator.pushReplacementNamed(context, Screens.agenda);
            },
          ),
          ListTile(
            leading: const Icon(Icons.business),
            title: const Text('Sponsors'),
            onTap: () {
              Navigator.pushReplacementNamed(context, Screens.sponsors);
            },
          ),
        ],
      ),
    );
  }
}
