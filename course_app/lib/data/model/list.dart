import 'package:flutter/cupertino.dart';

import 'course.dart';

class AppState extends ChangeNotifier{

  late final List<Course> _items = [];
  late List<Course> filtered;

  void filter(Category category){
      filtered = _items.where((element) => element.category == category).toList();
  }
}