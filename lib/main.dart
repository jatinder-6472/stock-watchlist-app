import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stock_watchlist/features/home/presentation/screens/home.dart';
import 'features/watchlist/data/repositories/slider_repo_imp.dart';
import 'features/watchlist/data/repositories/strock_repo_imp.dart';
import 'features/watchlist/presentation/bloc/slider_bloc.dart';
import 'features/watchlist/presentation/bloc/slider_event.dart';
import 'features/watchlist/presentation/bloc/stock_bloc.dart';
import 'features/watchlist/presentation/bloc/stock_event.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      
      providers: [
        BlocProvider(
          create: (_) => SliderBloc(SliderRepoImpl())..add(LoadSliderData()),
        ),
        BlocProvider(
          create: (_) => StockBloc(StockRepoImpl())..add(GetStocksList()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner:false,
        home: HomeScreen(),
      ),
    );
  }
}