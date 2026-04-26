import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/styles/style.dart';
import '../bloc/slider_bloc.dart';
import '../bloc/slider_state.dart';

class SliderWidget extends StatefulWidget {
  const SliderWidget({super.key});

  @override
  State<SliderWidget> createState() => _SliderWidgetState();
}

class _SliderWidgetState extends State<SliderWidget> {
  final PageController _controller = PageController();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SliderBloc, SliderState>(
      builder: (context, state) {
        if (state is SliderLoaderRun) {
          return SizedBox(height: 100,child: const Center(child: CircularProgressIndicator()));
        }

        if (state is SliderDataGet) {
          final data = state.data;
 
          return SizedBox(
            height: 100,
            child: PageView.builder(
              controller: _controller,
              itemCount: (data.length / 2).ceil(),
              itemBuilder: (context, pageIndex) {
                int firstIndex = pageIndex * 2;
                int secondIndex = firstIndex + 1;

                return Row(
                  children: [
                    Expanded(child: buildCard(data[firstIndex])),
                     (secondIndex < data.length) ?
                      Expanded(child: Row(
                        children: [
                          Container(
                            width: 1,
                            height: 60,
                            color: Colors.grey,
                          ),
                          buildCard(data[secondIndex]),
                        ],
                      ))
                    : const Spacer(),
                    
                  ],
                );
              },
            ),
          );
        }
        return const Center(
          child: CircularProgressIndicator(),
        );
      });
      
  }

  Widget buildCard(Map<String, String> item) {
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(12),
      
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item["name"]!,
            style: TextStyle(color: Styles.blackColor, fontSize: 16),
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              Text(
                item["value"]!,
                style:  TextStyle(
                  color: Styles.blackColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(width: 5,),
              Text(
                item["stockValue"]!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: (item['valueStatus'] == 'positive') ? Styles.greenColor : Styles.redColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                
                ),
              ),
            ],
          ),
        ],
      ),
    );
    
  }
}