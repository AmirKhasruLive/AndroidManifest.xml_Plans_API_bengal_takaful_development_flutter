import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  final VoidCallback onMenuTap;
  const HomeHeader({super.key, required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green.shade900,
      padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "Dashboard",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          InkWell(
            onTap: onMenuTap,
            borderRadius: BorderRadius.circular(30),
            child: const Padding(
              padding: EdgeInsets.all(8),
              child: Icon(Icons.menu, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}