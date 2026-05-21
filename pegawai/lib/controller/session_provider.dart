import 'package:flutter/material.dart';

class SessionProvider with ChangeNotifier {
  int? _outletId;

  int? get outletId => _outletId;

  void setOutletId(int id) {
    _outletId = id;
    notifyListeners();
  }

  void clearOutletId() {
    _outletId = null;
    notifyListeners();
  }
}
