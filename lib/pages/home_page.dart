import 'package:flutter/material.dart';
import 'profile_page.dart';
import 'media_page.dart';
import 'maps_page.dart';
import 'optioncontext_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
      ),

      body: ListView(
        children: [

          ListTile(
            title: const Text("Profile"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const ProfilePage(),
                ),
              );
            },
          ),

          ListTile(
            title: const Text("Media"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const MediaPage(),
                ),
              );
            },
          ),

          ListTile(
            title: const Text("Maps"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const MapsPage(),
                ),
              );
            },
          ),

          ListTile(
            title: const Text("Option Menu & Context Menu"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const OptionContextPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}