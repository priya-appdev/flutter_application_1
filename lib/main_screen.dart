import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/Home/screens/home_page.dart';
import 'package:flutter_application_1/features/Profile/screens/profile_page.dart';
import 'package:flutter_application_1/features/Setting/setting_page.dart';

class Mainscreen extends StatefulWidget{

  const Mainscreen({
    super.key
  });

  @override
  State<Mainscreen> createState() => _Mainscreen();
}

class _Mainscreen extends State<Mainscreen>{

  int selectedIndex = 0;

  final List<Widget> selectedScreen = [
    HomePage(),
    ProfilePage(),
    SettingPage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: selectedScreen[selectedIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashFactory: NoSplash.splashFactory,
          highlightColor: Colors.transparent
        ),
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
        onTap: (index){
          setState(() {
            selectedIndex = index;
          });
        },
          items: [
          BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home",),
          BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Settings')
        ]),
      ),
    );
  }
}