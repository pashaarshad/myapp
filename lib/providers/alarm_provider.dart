import 'package:flutter/material.dart';
import '../models/alarm.dart';

class AlarmProvider with ChangeNotifier {
  final List<Alarm> _alarms = [];

  List<Alarm> get alarms => _alarms;

  void addAlarm(Alarm alarm) {
    _alarms.add(alarm);
    notifyListeners();
  }

  void removeAlarm(String id) {
    _alarms.removeWhere((alarm) => alarm.id == id);
    notifyListeners();
  }

  void toggleAlarm(String id, bool isActive) {
    final alarm = _alarms.firstWhere((alarm) => alarm.id == id);
    alarm.isActive = isActive;
    notifyListeners();
  }
}
