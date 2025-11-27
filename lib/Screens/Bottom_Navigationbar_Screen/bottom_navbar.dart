import 'package:flutter/material.dart';
import 'package:spotifyapp/Screens/Bottom_Navigationbar_Screen/accountScreen.dart';
import 'package:spotifyapp/Screens/Bottom_Navigationbar_Screen/reportsScreen.dart';
import 'package:spotifyapp/Screens/Bottom_Navigationbar_Screen/home_screen.dart';

class BottomNavigationBarScreen extends StatefulWidget {
  const BottomNavigationBarScreen({super.key});

  @override
  State<BottomNavigationBarScreen> createState() =>
      _BottomNavigationBarScreenState();
}

class _BottomNavigationBarScreenState extends State<BottomNavigationBarScreen> {
  int _selectedIndex = 0;
  final List<Widget> dataList = [
    MyHomeScreen(),
    Reportsscreen(),
    AccountScreen(),
  ];
  void _onItemTapped(int Index) {
    setState(() {
      _selectedIndex = Index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: dataList[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.report), label: 'Reports'),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance),
            label: 'Profile',
          ),
        ],
        onTap: _onItemTapped,
      ),
    );
  }
}
