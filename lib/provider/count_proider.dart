//Single provider example with Consumer widget
import 'package:flutter/foundation.dart';

class CountProvider with ChangeNotifier{                  //ChangeNotifier wokr as setStaate
  int _count = 20;
  int get count => _count ;

  void setCount()
  {
    _count++;
    notifyListeners();                                   // notifyListeners() will notify all the listeners about the change
  }
}                    