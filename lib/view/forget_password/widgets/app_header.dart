import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {
  AppHeader({
    super.key,required this.title, required this.onTap
  });

  String title;
  VoidCallback onTap;


  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      leading: Container(
        decoration: BoxDecoration(
            shape: BoxShape.circle, color: const Color(0xFFF6F8FA)),
        child: IconButton(
          onPressed: onTap,
          icon: Icon(Icons.arrow_back),
        ),
      ),
      title: Text(
        title,
        maxLines:2,
        softWrap: true,
        style: Theme.of(context).textTheme.headlineSmall!.copyWith(
            color: const Color(0xFF382F2C),
            fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}