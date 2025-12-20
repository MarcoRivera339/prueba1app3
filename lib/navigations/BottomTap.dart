import 'package:flutter/material.dart';
import 'package:prueba1/screens/Screen1.dart';
import 'package:prueba1/screens/Screen2.dart';
import 'package:prueba1/screens/Screen3.dart';
import 'package:prueba1/screens/Screen4.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int selectedIndex = 0;

  final List<Widget> screens = const [
    Screen1(),
    Screen2(),
    Screen3(),
    Screen4(),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: screens[selectedIndex],
        ),
        BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          currentIndex: selectedIndex,
          onTap: (int index) {
            setState(() {
              selectedIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.filter_1),
              label: 'Ejercicio 1',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.filter_2),
              label: 'Ejercicio 2',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.filter_3),
              label: 'Ejercicio 3',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.filter_4),
              label: 'Ejercicio 4',
            ),
          ],
        ),
      ],
    );
  }
}