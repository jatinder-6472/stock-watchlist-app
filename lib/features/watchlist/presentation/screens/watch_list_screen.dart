import 'package:flutter/material.dart';
import 'package:stock_watchlist/features/watchlist/presentation/screens/stock_screen.dart';
import '../widgets/edit_button.dart';
import '../widgets/search_widget.dart';
import '../widgets/slider_widget.dart';
import '../widgets/tab_widget.dart';

class WatchListScreen extends StatefulWidget {
  const WatchListScreen({super.key});

  @override
  State<WatchListScreen> createState() => _WatchListScreenState();
}

class _WatchListScreenState extends State<WatchListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child:  Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            SliderWidget(),
            SizedBox(height: 10),
            SearchBarWidget(),
            SizedBox(height: 20),
            TabWidget(),
            SizedBox(height: 10),
            EditButton(),
            Expanded(
              child: StockScreen()
            ),
          ],
        ),
      ),
    );
  }
}


