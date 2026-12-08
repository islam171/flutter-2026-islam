import 'package:flutter/cupertino.dart';

class ThemeModel extends ChangeNotifier{

  bool isLight = true;

  toggle(){
    isLight != isLight;
    notifyListeners();
  }

}