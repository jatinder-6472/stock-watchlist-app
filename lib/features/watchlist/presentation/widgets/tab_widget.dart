import 'package:flutter/material.dart';
import 'package:stock_watchlist/shared/styles/style.dart';

class TabWidget extends StatefulWidget {
  const TabWidget({super.key});

  @override
  State<TabWidget> createState() => _TabWidgetState();
}

class _TabWidgetState extends State<TabWidget> {
  int selectedIndex = 0;

  final List<String> tabs = ["Watchlist1", "Watchlist2", "Watchlist3"];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = selectedIndex == index;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    tabs[index],
                    style: TextStyle(
                      color: Styles.blackColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 6),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    height: 2,
                    width: isSelected ? 60 : 0,
                    color: isSelected ? Styles.blackColor : Styles.whiteColor,
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}