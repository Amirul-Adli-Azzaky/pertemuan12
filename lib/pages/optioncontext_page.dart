import 'package:flutter/material.dart';

class OptionContextPage extends StatefulWidget {
  const OptionContextPage({super.key});

  @override
  State<OptionContextPage> createState() =>
      _OptionContextPageState();
}

class _OptionContextPageState
    extends State<OptionContextPage> {

  String selectedMenu = "Belum memilih";

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Option & Context Menu",
        ),

        actions: [

          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() {
                selectedMenu = value;
              });
            },

            itemBuilder: (context) => [

              const PopupMenuItem(
                value: "Profile",
                child: Text("Profile"),
              ),

              const PopupMenuItem(
                value: "Settings",
                child: Text("Settings"),
              ),

              const PopupMenuItem(
                value: "Logout",
                child: Text("Logout"),
              ),
            ],
          ),
        ],
      ),

      body: Center(
        child: GestureDetector(

          onLongPressStart: (details) {

            showMenu(
              context: context,

              position: RelativeRect.fromLTRB(
                details.globalPosition.dx,
                details.globalPosition.dy,
                0,
                0,
              ),

              items: [

                const PopupMenuItem(
                  value: "Edit",
                  child: Text("Edit"),
                ),

                const PopupMenuItem(
                  value: "Delete",
                  child: Text("Delete"),
                ),
              ],
            ).then((value) {

              if (value != null) {
                setState(() {
                  selectedMenu = value;
                });
              }
            });
          },

          child: Container(
            padding: const EdgeInsets.all(20),
            color: Colors.blue,

            child: const Text(
              "Tekan Lama Disini",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
              ),
            ),
          ),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
          "Menu Dipilih : $selectedMenu",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}