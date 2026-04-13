import 'package:flutter/material.dart';
import 'package:manajemen_fe/widget/mainContent.dart';
import 'package:manajemen_fe/widget/rightPanel.dart';
import 'package:manajemen_fe/widget/sideBar.dart';

class Homepages extends StatefulWidget {
  const Homepages({super.key});

  @override
  State<Homepages> createState() => _HomepagesState();
}

class _HomepagesState extends State<Homepages> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Row(
        children: [
          Sidebar(),
         
          Expanded(
            flex: 3,
            child: MainContent()),

          Expanded(
            flex: 1,
            child: RightPanel())
        ],
      )
    );
  }
}