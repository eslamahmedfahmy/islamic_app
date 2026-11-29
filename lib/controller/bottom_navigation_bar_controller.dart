import 'package:material_ui/material_ui.dart';

/// Holds the selected tab of the bottom navigation bar.
class HomeController extends ChangeNotifier {
  int _index = 1;
  int get index => _index;

  void select(int value) {
    if (value == _index) return;
    _index = value;
    notifyListeners();
  }
}
