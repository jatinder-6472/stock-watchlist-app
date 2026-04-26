import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/slide_repo.dart';
import 'slider_event.dart';
import 'slider_state.dart';

class SliderBloc extends Bloc<SliderEvent, SliderState> {
  final SliderRepository repo;
  SliderBloc(this.repo) : super(SliderInit()) {
    on<LoadSliderData>((event, emit) async {
      emit(SliderLoaderRun());

      final data = await repo.fetchSliderData();

      emit(SliderDataGet(data));
    });
  }
}