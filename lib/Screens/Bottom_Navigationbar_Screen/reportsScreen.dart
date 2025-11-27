import 'package:flutter/material.dart';

class Reportsscreen extends StatefulWidget {
  const Reportsscreen({super.key});

  @override
  State<Reportsscreen> createState() => _ReportsscreenState();
}

class _ReportsscreenState extends State<Reportsscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Reports")),
        backgroundColor: Colors.black38,
      ),
    );
  }
}
