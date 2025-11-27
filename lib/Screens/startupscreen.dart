import 'package:flutter/material.dart';
import 'package:spotifyapp/Screens/registerscreen.dart';

class startupscreen extends StatelessWidget {
  const startupscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(1212),

      body: Center(
        child: Container(
          height: MediaQuery.of(context).size.width * 0.7,
          width: MediaQuery.of(context).size.width * 0.7,

          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => registerscreen()),
              );
            },

            child: Image.asset('assets/images/logo.png', fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }
}
