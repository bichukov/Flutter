import 'package:flutter/material.dart';
import 'package:hw_16/homework_one/counter_list.dart';

class CounterListModel extends ChangeNotifier {
  final List<CounterList> list = List.empty(growable: true);

  void addNote(String title, String category) {
    list.add(CounterList(name: title, category: category));
    notifyListeners();
  }

  void removeNote(int index) {
    list.removeAt(index);
    notifyListeners();
  }
}