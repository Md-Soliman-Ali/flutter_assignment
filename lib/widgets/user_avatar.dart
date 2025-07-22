import 'package:flutter/material.dart';

class UserAvatar extends StatelessWidget {
  final String name;
  final String imagePath;

  const UserAvatar({super.key, required this.name, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: SizedBox(
        width: 54,
        height: 54,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipOval(child: Image.asset(imagePath, width: 54, height: 54, fit: BoxFit.cover)),
            const SizedBox(height: 4),
            Text(
              name,
              style: const TextStyle(fontSize: 13),
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
