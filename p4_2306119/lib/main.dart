import 'package:flutter/material.dart';
import 'package:p4_2306119/quest_widget.dart';
import 'package:p4_2306119/widget/chip_widget.dart';
import 'package:p4_2306119/widget/header_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PETUALANGAN HITAM',
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "BLACK COLONY",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(255, 242, 238, 237),
            ),
          ),
          backgroundColor: Colors.deepPurpleAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              HeaderWidget(name: "Pikuk", role: "Dragon Knight", level: 999),
              Row(children: [
                ChipWidget(label: "HP: 999"),
                SizedBox(width: 8,),
                ChipWidget(label: "MP: 999"),
                SizedBox(width: 8,),
                ChipWidget(label: "GOLD: 999"),
              ],),
              SizedBox( height: 12,),
              Text("Today's Quest", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),),
              QuestWidget()
            ],
          ),
          ),
      ),
    );
  }
}