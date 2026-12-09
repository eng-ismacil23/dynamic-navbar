
import 'package:dynamic_pages/controller/nav_bar_controller.dart';
import 'package:dynamic_pages/view/explore.dart';
import 'package:dynamic_pages/view/home.dart';
import 'package:dynamic_pages/view/settings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Main_shell extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final navController = context.watch<NavBarController>();
    return Scaffold(
      appBar: AppBar(
        title: Text(navController.navItems[navController.index].label),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.dark_mode)),
        ],
      ),
      body: IndexedStack(
        index: navController.index,
        children: [
          Home(),
          Explore(),
          Settings(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: navController.index,
        onDestinationSelected: context.read<NavBarController>().select,
        destinations: [
        for(var item in navController.navItems)
        NavigationDestination(icon: item.icon, label: item.label)
      ]),
    );
  }
}