import 'package:flutter/material.dart';

class VarilkaAppBar extends StatelessWidget implements PreferredSizeWidget {
  const VarilkaAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),

      centerTitle: true,

      title: const Text('Vařilka'),

      actions: [
        IconButton(icon: const Icon(Icons.account_circle), onPressed: () {}),
      ],
    );
  }
}
