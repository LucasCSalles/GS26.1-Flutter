import 'package:flutter/material.dart';
import 'app_logo.dart';

class ViaOrbitTopBar extends StatelessWidget implements PreferredSizeWidget {
  final List<Widget>? actions;

  const ViaOrbitTopBar({super.key, this.actions});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF0A1628),
      elevation: 0,
      title: const AppLogo(),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
