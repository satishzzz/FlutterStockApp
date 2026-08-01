import 'package:flutter/material.dart';

class AppBarSection extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool centerTitle;
  final List<Widget>? actions;
  final Widget? leading;

  const AppBarSection({super.key, required this.title, this.centerTitle = true, this.actions, this.leading});

  @override
  Widget build(BuildContext context) {
    return AppBar(title: Text(title), centerTitle: centerTitle, actions: actions, leading: leading);
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
