import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool toggle = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                ListTile(leading: const Icon(Icons.shopping_bag), title: const Text("My Orders"), onTap: () {}),
                ListTile(leading: const Icon(Icons.location_on), title: const Text("Shipping Address"), onTap: () {}),
                ListTile(
                  leading: const Icon(Icons.notifications),
                  title: const Text("Notifications"),
                  onTap: () {
                    context.push("/notification");
                  },
                ),

                SwitchListTile(
                  secondary: const Icon(Icons.toc_sharp),
                  title: const Text("Toggle"),
                  value: toggle,
                  onChanged: (value) {
                    setState(() {
                      toggle = value;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
