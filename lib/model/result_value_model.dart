import 'package:flutter/material.dart';

class ResultValueProvider extends ChangeNotifier {
  String _resultValue;
  String _detailView;

  ResultValueProvider({required String resultValue, required String detailView})
      : _detailView = detailView,
        _resultValue = resultValue;

  String get resultValue => _resultValue;

  set resultValue(String value) {
    _resultValue = value;
    notifyListeners();
  }

  String get detailView => _detailView;

  set detailView(String value) {
    _detailView = value;
    notifyListeners();
  }
}
