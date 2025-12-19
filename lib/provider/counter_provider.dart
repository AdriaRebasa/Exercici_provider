import 'package:flutter/material.dart';
import 'package:flutter_application_1/preferences/preferences.dart';

class CounterProvider extends ChangeNotifier {
  final CounterStorage _storage = CounterStorage();

  int _counter = 0;
  int get counter => _counter;

  CounterProvider() {
    _load();
  }

  Future<void> _load() async {
    _counter = await _storage.loadCounter();
    notifyListeners();
  }

  Future<void> increment() async {
    _counter++;
    notifyListeners();
    await _storage.saveCounter(_counter);
  }

  Future<void> reset() async {
    _counter = 0;
    notifyListeners();
    await _storage.saveCounter(_counter);
  }
}
