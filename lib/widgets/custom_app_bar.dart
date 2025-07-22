import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const CustomAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.deepPurple,
      title: Text(title, style: const TextStyle(color: Colors.white)),
      leading: const Icon(Icons.menu, color: Colors.white),
      actions: const [
        Icon(Icons.search, color: Colors.white),
        SizedBox(width: 30),
        Icon(Icons.shopping_cart_outlined, color: Colors.white),
        SizedBox(width: 30),
        Icon(Icons.favorite_border, color: Colors.white),
        SizedBox(width: 20),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
