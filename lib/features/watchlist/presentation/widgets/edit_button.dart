import 'package:flutter/material.dart';
import 'package:stock_watchlist/shared/styles/style.dart';

import '../screens/stock_edit_screen.dart';


class EditButton extends StatefulWidget {
  const EditButton({super.key});

  @override
  State<EditButton> createState() => _EditButtonState();
}

class _EditButtonState extends State<EditButton> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => StockEditScreen(),
          ),
        );
          },
          child: Container(
            margin: EdgeInsets.only(right: 20),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              color: Styles.tealColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text(
              "Edit Watchlist",
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}