import '../../domain/repositories/slide_repo.dart';

class SliderRepoImpl implements SliderRepository {
  @override
  Future<List<Map<String, String>>> fetchSliderData() async {
    await Future.delayed(const Duration(seconds: 2));

    return [
      {"name": "NIFTY 50", "value": "22,500", "stockValue": '1.45(+0.45%)',"valueStatus":"positive"},
      {"name": "BANK NIFTY", "value": "48,200", "stockValue":'-115(-3.01%)',"valueStatus":"negative"},
      {"name": "FIN NIFTY", "value": "21,100", "stockValue":'786(+3.98%)',"valueStatus":"positive"},
      {"name": "SENSEX", "value": "74,300", "stockValue":'145(-0.3%)',"valueStatus":"negative"},
      {"name": "MIDCAP NIFTY", "value": "12,800", "stockValue":'924(+0.34%)',"valueStatus":"positive"},
    ];
  }
}