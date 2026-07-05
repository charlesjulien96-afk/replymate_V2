import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Paramètres"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Profil"),
            subtitle: Text("Gérer votre compte"),
          ),
          Divider(),

          ListTile(
            leading: Icon(Icons.notifications),
            title: Text("Notifications"),
            subtitle: Text("Configurer les rappels"),
          ),
          Divider(),

          ListTile(
            leading: Icon(Icons.language),
            title: Text("Langue"),
            subtitle: Text("Français"),
          ),
          Divider(),

          ListTile(
            leading: Icon(Icons.dark_mode),
            title: Text("Mode sombre"),
            subtitle: Text("Bientôt disponible"),
          ),
          Divider(),

          ListTile(
            leading: Icon(Icons.info),
            title: Text("À propos"),
            subtitle: Text("ReplyMate v1.0"),
          ),
        ],
      ),
    );
  }
}