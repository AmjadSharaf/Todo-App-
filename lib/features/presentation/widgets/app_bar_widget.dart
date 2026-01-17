import 'package:flutter/material.dart';
import 'package:todo/core/color.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40, left: 20, bottom: 20),
      child: Row(
        children: [
          Icon(Icons.playlist_add_check, size: 40, color: AppColor.iconColor),
          SizedBox(width: 20),
          Text(
            "Todo App ",
            style: TextStyle(
              fontSize: 40,
              color: AppColor.iconColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
