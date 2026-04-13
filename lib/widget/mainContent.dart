import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:manajemen_fe/controllers/AuthController.dart';

class MainContent extends StatelessWidget {

 
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            fbigCard(),
            SizedBox(height: 20),
            bigCard(),
            SizedBox(height: 20),
            statsRow(),
          ],
        ),
      ),
    );
  }

  Widget fbigCard() {
     final authC = Get.find<Authcontroller>();
    return Column(
      
      children: [
        Container(
          height: 100,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 231, 218, 255),
            borderRadius: BorderRadius.circular(20)
          ),
          child: Obx(()=> Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Hello ",
              style: TextStyle(fontSize: 18),
              ),
              
              Text(
                authC.userName.value,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ))
        ),
      ],
    );
  }

  Widget bigCard() {
    return Container(
      height: 200,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 231, 218, 255),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(child: Text("Chart Here")),
    );
  }

  Widget statsRow() {
    return Row(
      children: [
        statCard("Subscribers", "5,095"),
        statCard("Streams", "47,095"),
        statCard("Engagement", "25.81"),
        statCard("Watch Time", "45.42"),
      ],
    );
  }

  Widget statCard( String title, String value) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(5),
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 231, 218, 255),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            
            Text(title),
            SizedBox(height: 10),
            Text(value, style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}