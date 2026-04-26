abstract class SliderState {}

class SliderInit extends SliderState {}

class SliderLoaderRun extends SliderState {}

class SliderDataGet extends SliderState {
  final List<Map<String, String>> data;

  SliderDataGet(this.data);
}