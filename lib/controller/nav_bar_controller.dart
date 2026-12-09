import 'package:dynamic_pages/model/nav_bar_model.dart';
import 'package:flutter/material.dart';

class NavBarController extends ChangeNotifier {
  int _index = 0;
  int get index=> _index;
List<NavBarModel> navItems = [
  NavBarModel(label: "Home", icon: Icon(Icons.home)),
  NavBarModel(label: "Explore", icon: Icon(Icons.explore)),
  NavBarModel(label: "Settings", icon: Icon(Icons.settings)),
];

select(value){
  _index = value;
  notifyListeners();
}
}