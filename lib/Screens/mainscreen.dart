import 'package:flutter/material.dart';
import 'package:spotifyapp/Screens/homescreen.dart';
import 'package:spotifyapp/Screens/homescreen.dart';
import 'package:spotifyapp/Screens/searchscreen.dart';
import 'package:spotifyapp/Screens/premiumscreen.dart';
import 'package:spotifyapp/Screens/libraryscreen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<Widget> getScreens() {
  return [
    homescreen(openDrawer: () => _scaffoldKey.currentState!.openDrawer()),
    searchscreen(),
    libraryscreen(),
    premiumscreen(),
    
  ];
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.black,
      drawerEnableOpenDragGesture: false,

      drawer: Padding(
        padding: const EdgeInsets.only(top: 50.0),
        child: Drawer(
          backgroundColor: const Color.fromARGB(255, 39, 39, 39),
          child: ListView(
            padding: EdgeInsets.zero,
            children: const [
              DrawerHeaderWidget(),
              DrawerItem(icon: Icons.add, title: "Add account"),
              DrawerItem(icon: Icons.bolt, title: "What's new"),
              DrawerItem(icon: Icons.access_time, title: "Recents"),
              DrawerItem(icon: Icons.campaign, title: "Your Updates"),
              DrawerItem(icon: Icons.settings, title: "Settings and privacy"),
            ],
          ),
        ),
      ),

      body: getScreens()[_selectedIndex],


      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(131313),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.library_music), label: "Library"),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage("assets/images/whitelogo.png")),
            label: 'Premium',
          ),
        ],
      ),
    );
  }
}

class DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const DrawerItem({required this.icon, required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: TextStyle(color: Colors.white)),
      onTap: () {
        Navigator.pop(context);
      },
    );
  }
}

class DrawerHeaderWidget extends StatelessWidget {
  const DrawerHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: const Color.fromARGB(255, 39, 39, 39),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.blue,
            child: Text("K", style: TextStyle(color: Colors.black, fontSize: 22)),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("kuldeepsinh jadeja", style: TextStyle(color: Colors.white, fontSize: 16)),
              Text("View profile", style: TextStyle(color: Colors.grey, fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }
}
