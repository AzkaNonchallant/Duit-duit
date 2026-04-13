import 'package:flutter/material.dart';
class Sidebar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Dashboard", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 30),

          sidebarItem(Icons.dashboard, "Dashboard"),
          sidebarItem(Icons.person, "Profile"),
          sidebarItem(Icons.folder, "Projects"),
          sidebarItem(Icons.settings, "Settings"),
        ],
      ),
    );
  }

  Widget sidebarItem(IconData icon, String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey),
          SizedBox(width: 10),
          Text(title),
        ],
      ),
    );
  }
}