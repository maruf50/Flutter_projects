import 'package:flutter/material.dart';

class ProfileDrawer extends StatefulWidget {
  const ProfileDrawer({super.key});

  @override
  State<ProfileDrawer> createState() => _ProfileDrawerState();
}

class _ProfileDrawerState extends State<ProfileDrawer> {
  final String _name = "Maruf";
  final String _id = "0112330807";
  final String _balance = "1.25";

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DrawerHeader(
            child: Text("Profile Options", style: TextStyle(fontSize: 20)),
          ),
          ListTile(title: Text("Name: $_name")),
          ListTile(title: Text("ID: $_id")),
          ListTile(title: Text("Balace: $_balance USD")),
        ],
      ),
    );
  }
}
