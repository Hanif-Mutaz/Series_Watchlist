import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'screens/home_screen.dart';
import 'screens/add_screen.dart';
import 'screens/profile_screen.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final screens = <Widget>[HomeScreen(), AddScreen(), ProfileScreen()];

  var screenIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Watchlist",
      home: Obx(
        () => Scaffold(
          body: screens[screenIndex.value],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: screenIndex.value,
            selectedItemColor: Colors.deepPurple,
            onTap: (value) => screenIndex(value),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.movie),
                label: "Watchlist",
              ),
              BottomNavigationBarItem(icon: Icon(Icons.add), label: "Tambah"),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "Profil",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
