import 'package:flutter/material.dart';

class QuestWidget extends StatefulWidget {
  const QuestWidget({super.key});

  @override
  State<QuestWidget> createState() => _QuestWidgetState();
}

class _QuestWidgetState extends State<QuestWidget> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Quest telah selesai! ✓'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );
      },
      child: Ink(
        decoration: BoxDecoration(
          color: Colors.grey.withAlpha(14),
          borderRadius: BorderRadius.circular(10),
          border: .all(color: Colors.black.withAlpha(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha(14),
              blurRadius: 10,
              offset: Offset(0, 5)
            )
          ]

        ),
        child:Row(children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.purpleAccent.withAlpha(30),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.task_alt, color: Colors.purpleAccent, size: 48),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text("Mencari MBG",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18
                ),),
                SizedBox(height: 8,),
                Text("Kasih Girah MBG agar Gizi-nya terpenuhi",
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 14
                ),)
              ],
            )
          )
        ],)
      )
    );
  }
}