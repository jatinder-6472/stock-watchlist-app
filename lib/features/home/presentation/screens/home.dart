import 'package:flutter/material.dart';

import '../../../../shared/styles/style.dart';
import '../../../watchlist/presentation/screens/watch_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: IndexedStack(
        index: currentIndex,
        children: [
          WatchListScreen(),
          Center(child: Text("second Screen")),
          Center(child: Text("third Screen")),
          Center(child: Text("fourth Screen")),
        ],
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Styles.transparent,
          highlightColor: Styles.transparent,
        ),
        child:  BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Styles.tealColor,
          unselectedItemColor: Styles.blackColor,
          currentIndex: currentIndex,
          onTap: (index){
            setState(() {
              currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.bookmark_border),
              label: "watchlist",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.flash_on_sharp ),
              label: "GTT+",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_balance_wallet_rounded),
              label: "Funds",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_sharp),
              label: "Profile",
            ),
          ],
        ),
      )
    );
  }
}