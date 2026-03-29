import "package:flutter/material.dart";
import "package:power/screens/pageone_screen.dart";
import "package:power/screens/pagetwo_screen.dart";
import "package:power/screens/pagethree_screen.dart";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MainScreen());
  }
}

// stateful widget MainScreen
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int tapindex = 0;
  List<Widget> screens = [
    //pageone,
    Pageone(),
    Pagetwo(),
    pageThree(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Flutter App")),
      body: screens[tapindex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: tapindex,
        onTap: (index) {
          setState(() {
            tapindex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
