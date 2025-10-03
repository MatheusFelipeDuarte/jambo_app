import 'base_viewmodel.dart';

class HomeViewModel extends BaseViewModel {
  int _counter = 0;
  int get counter => _counter;

  void increment() {
    _counter++;
    notifyListeners();
  }

  Future<void> loadInitialData() async {
    await executeWithLoading(() async {
      await Future<void>.delayed(const Duration(milliseconds: 400));
    });
  }
}