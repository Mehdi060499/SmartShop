import 'package:flutter/material.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title; // <-- paramètre ajouté

  const HomeAppBar({super.key, this.title = 'Hello, Alex'}); // valeur par défaut

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF161022),
      elevation: 0,
      title: Row(
        children: [
          const Icon(Icons.storefront, color: Color(0xFF5B13EC), size: 30),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title, // <-- utiliser le paramètre
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
